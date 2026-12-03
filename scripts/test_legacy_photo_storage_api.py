"""Exercise the installed Storage API on the disposable CI backend only."""

import json
import os
import subprocess
import uuid
from pathlib import Path
from urllib.error import HTTPError
from urllib.request import ProxyHandler, Request, build_opener


def main():
    if os.environ.get("GITHUB_ACTIONS") != "true":
        raise SystemExit("Requires the disposable GitHub Actions backend")
    status = json.loads(subprocess.check_output(["supabase", "status", "-o", "json"], timeout=30))
    root = status["API_URL"]
    if root not in {"http://127.0.0.1:54321", "http://localhost:54321"}:
        raise SystemExit("Refusing a nonlocal Storage endpoint")
    key = status.get("ANON_KEY") or status["PUBLISHABLE_KEY"]
    opener = build_opener(ProxyHandler({}))

    def api(label, path, *, token=None, body=None, raw=None, upsert=False, expected=(200,)):
        headers = {"apikey": key, "Content-Type": "application/json"}
        if token:
            headers["Authorization"] = "Bearer " + token
        if raw is not None:
            headers.update({"Content-Type": "image/png", "x-upsert": str(upsert).lower()})
        data = raw if raw is not None else (json.dumps(body).encode() if body is not None else None)
        try:
            with opener.open(Request(root + path, data=data, headers=headers), timeout=15) as result:
                code, payload = result.status, result.read()
        except HTTPError as error:
            code, payload = error.code, b""
        if code not in expected:
            raise AssertionError(f"{label}: expected HTTP {expected}, got {code}")
        return payload

    def login(name):
        return json.loads(api("fixture sign-in", "/auth/v1/token?grant_type=password",
                              body={"email": name + "@blab.test", "password": "Blab-local-123!"}))

    def rpc(name, token, body):
        return json.loads(api(name, "/rest/v1/rpc/" + name, token=token, body=body))

    alice, bob = login("alice"), login("bob")
    sender, recipient = alice["access_token"], bob["access_token"]
    actor = alice["user"]["id"]
    chat = rpc("create_group", sender, {"group_name": "Legacy photo upload CI"})[0]["chat_id"]
    invitation = rpc("create_group_invite", sender, {"p_chat_id": chat})[0]["token"]
    rpc("join_group", recipient, {"invite_token": invitation})
    image = Path("assets/icon/launcher_icon.png").read_bytes()
    message = str(uuid.uuid4())
    original, preview = (f"{chat}/{actor}/{message}{suffix}" for suffix in (".png", ".preview.png"))
    upload = "/storage/v1/object/message-media/"
    download = "/storage/v1/object/authenticated/message-media/"
    signing = "/storage/v1/object/sign/message-media"
    denied = (400, 401, 403, 404)

    # Simulate the app restarting the same send after the original got stored.
    for path in (original, original, preview):
        api("upload or retry", upload + path, token=sender, raw=image, upsert=True, expected=(200, 201))
    for token in (sender, recipient):
        for path in (original, preview):
            api("pending read denied", download + path, token=token, expected=denied)
        api("pending sign denied", signing + "/" + original, token=token,
            body={"expiresIn": 60}, expected=denied)

    api("create image message", "/rest/v1/messages", token=sender, expected=(201,),
        body={"id": message, "chat_id": chat, "sender_id": actor, "message_type": "image", "body": ""})
    api("attach private images", "/rest/v1/message_attachments", token=sender, expected=(201,),
        body={"message_id": message, "chat_id": chat, "storage_bucket": "message-media",
              "storage_path": original, "mime_type": "image/png", "byte_size": len(image),
              "preview_storage_path": preview, "preview_mime_type": "image/png", "preview_byte_size": len(image)})
    for path in (original, preview):
        if api("read linked photo", download + path, token=recipient) != image:
            raise AssertionError("Delivered fixture bytes differ")
    api("sign linked photo", signing + "/" + original, token=recipient, body={"expiresIn": 60})
    print("Legacy photo API: first upload, partial-send retry, pending privacy and recipient read passed.")


if __name__ == "__main__":
    main()
