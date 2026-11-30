-- Talc schema: Course 1, Lab 1 starting point.
-- users is done for you. Write conversations and messages the same way,
-- then load this file in the SQL Shell with:  \i /root/talc/schema.sql

-- One row per person who uses the app.
CREATE TABLE IF NOT EXISTS users (
    id           UUID        NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
    email        STRING      NOT NULL UNIQUE,
    display_name STRING      NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- TODO 1: CREATE TABLE IF NOT EXISTS conversations (one row per chat thread)
--   id          UUID primary key, DEFAULT gen_random_uuid()  (like users.id)
--   user_id     UUID NOT NULL, REFERENCES users (id) ON DELETE CASCADE
--   title       STRING NOT NULL, DEFAULT 'New conversation'
--   model       STRING NOT NULL, DEFAULT 'talc-stub'
--   created_at  TIMESTAMPTZ NOT NULL, DEFAULT now()
--   updated_at  TIMESTAMPTZ NOT NULL, DEFAULT now()
--   Last line inside the parentheses:
--     INDEX conversations_user_recent_idx (...)  -- a user's conversations, newest first


-- TODO 2: CREATE TABLE IF NOT EXISTS messages (one row per chat turn)
--   id               UUID primary key, DEFAULT gen_random_uuid()
--   conversation_id  UUID NOT NULL, REFERENCES conversations (id) ON DELETE CASCADE
--   role             STRING NOT NULL, CHECK (role IN ('user', 'assistant', 'system', 'tool'))
--   content          JSONB NOT NULL
--   created_at       TIMESTAMPTZ NOT NULL, DEFAULT clock_timestamp()
--   Last line inside the parentheses:
--     INDEX messages_conversation_idx (...)  -- a conversation's messages in order, oldest first
