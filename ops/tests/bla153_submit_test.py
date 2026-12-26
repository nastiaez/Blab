"""BLA-153 integration check. Run only on a disposable loopback Supabase stack.

Set TEST_ANON_KEY, TEST_SERVICE_KEY from that stack. Seed a verified Google-only
fixture directly in the disposable database, not through a hosted provider.
"""
import json
import os
import re
import time
import uuid
from urllib.error import HTTPError
from urllib.request import Request, urlopen

AUTH = "http://127.0.0.1:59421/auth/v1"
MAIL = "http://127.0.0.1:59424/api/v1"
key = os.environ["TEST_ANON_KEY"]
admin = os.environ["TEST_SERVICE_KEY"]
password = uuid.uuid4().hex + "Aa1!"


def request(url, data=None, token=key):
    headers = {"Content-Type": "application/json", "apikey": token,
               "Authorization": "Bearer " + token}
    req = Request(url, headers=headers,
                  data=json.dumps(data).encode() if data is not None else None)
    try:
        with urlopen(req, timeout=10) as res:
            return res.status, json.load(res)
    except HTTPError as exc:
        return exc.code, json.load(exc)


def signup(address):
    return request("http://127.0.0.1:59553", {"email": address, "password": password,
                                     "data": {"signup_confirmation_flow": "email_code_v1"}})


def inbox(address):
    status, box = request(MAIL + "/messages", token="")
    assert status == 200
    return [m for m in box["messages"] if any(
        to["Address"] == address for to in m["To"])]


google = os.environ["TEST_GOOGLE_FIXTURE_ID"]
status, original = request(AUTH + "/admin/users/" + google, token=admin)
assert status == 200 and original["email_confirmed_at"]
assert [i["provider"] for i in original["identities"]] == ["google"]
address = original["email"]
assert address.endswith("@example.test")
before = len(inbox(address))
status, err = signup(address)
assert status == 200 and err == {"result": "existing"}, (status, err.get("error_code"))
assert len(inbox(address)) == before
assert request(AUTH + "/admin/users/" + google, token=admin)[1]["identities"] == original["identities"]
print("PASS: confirmed Google-only account receives duplicate error, no code, original identity unchanged")

fresh = "mia-" + uuid.uuid4().hex + "@example.test"
status, pending = signup(fresh)
assert status == 200 and pending == {"result":"pending"}
time.sleep(2)
assert len(inbox(fresh)) == 1
status, again = signup(fresh)
assert status == 200 and again == {"result":"pending"}
time.sleep(2)
messages = inbox(fresh)
assert len(messages) == 2
status, message = request(MAIL + "/message/" + messages[0]["ID"], token="")
code = re.search(r"\b\d{6}\b", message["Text"])
assert status == 200 and code
status, session = request(AUTH + "/verify", {"type": "signup", "email": fresh, "token": code[0]})
assert status == 200 and session["user"]["email"] == fresh and session["access_token"]
print("PASS: new signup receives a code; unfinished signup resumes; latest code verifies original signup")

assert signup(fresh)[1] == {"result":"existing"}
for _ in range(12):  # May straddle the per-minute window.
    last = signup(address)
    if last[1] == {"result":"limited"}: break
assert last[1] == {"result":"limited"}
assert request("http://127.0.0.1:59421/rest/v1/rpc/finish_signup_submit",
               {"p_email":address,"p_signup_id":google})[0] in (401,403,404)
print("PASS: confirmed email routes to login; repeated attempts capped; client cannot read account classification directly")
