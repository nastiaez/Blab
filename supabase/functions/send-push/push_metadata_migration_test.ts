import { PGlite } from "npm:@electric-sql/pglite";
import { assertEquals, assertRejects } from "jsr:@std/assert";

for (const groups of [false, true]) {
  Deno.test(
    "claimed message metadata: " + (groups ? "groups" : "legacy"),
    async () => {
      const db = new PGlite();
      try {
        const event = "11111111-1111-4111-8111-111111111111";
        const message = "22222222-2222-4222-8222-222222222222";
        const chat = "33333333-3333-4333-8333-333333333333";
        const actor = "44444444-4444-4444-8444-444444444444";
        const otherChat = "55555555-5555-4555-8555-555555555555";
        await db.exec(
          "create role anon; create role authenticated; create role service_role;" +
            "create table chats (id uuid primary key);" +
            "create table messages (id uuid primary key, chat_id uuid, sender_id uuid, message_type text, deleted_at timestamptz, body text);" +
            "create table push_notification_events (id uuid primary key, event_type text, source_key text, chat_id uuid, actor_id uuid, status text);",
        );
        if (groups) {
          await db.exec(
            "alter table chats add chat_kind text default 'group', add title text default 'Fixture group'",
          );
        }
        await db.exec(
          await Deno.readTextFile(
            new URL(
              "../../migrations/20261201000001_claimed_push_message_metadata.sql",
              import.meta.url,
            ),
          ),
        );
        await db.query("insert into chats (id) values ($1),($2)", [
          chat,
          otherChat,
        ]);
        await db.query(
          "insert into messages values ($1,$2,$3,'image',null,'not returned')",
          [message, chat, actor],
        );
        await db.query(
          "insert into push_notification_events values ($1,'chat_message',$2,$3,$4,'processing')",
          [event, message, chat, actor],
        );
        const readMetadata = () =>
          db.query(
            "select * from public.get_claimed_push_message_metadata($1)",
            [event],
          );
        for (const role of ["anon", "authenticated"]) {
          await db.exec("set role " + role);
          await assertRejects(readMetadata);
          await db.exec("reset role");
        }
        await db.exec("set role service_role");
        await assertRejects(() => db.query("select body from public.messages"));
        await assertRejects(() => db.query("select * from public.chats"));
        assertEquals((await readMetadata()).rows, [{
          message_id: message,
          message_type: "image",
          group_title: groups ? "Fixture group" : null,
        }]);
        await db.exec("reset role");
        await db.query("update push_notification_events set chat_id=$1", [
          otherChat,
        ]);
        assertEquals((await readMetadata()).rows, []);
        await db.query(
          "update push_notification_events set chat_id=$1, status='pending'",
          [chat],
        );
        assertEquals((await readMetadata()).rows, []);
        await db.query(
          "update push_notification_events set status='processing', source_key='invalid'",
        );
        assertEquals((await readMetadata()).rows, []);
        await db.query("update push_notification_events set source_key=$1", [
          message,
        ]);
        await db.exec("update messages set deleted_at=now()");
        assertEquals((await readMetadata()).rows, []);
      } finally {
        await db.close();
      }
    },
  );
}
