-- Talc schema: Course 1, Lab 1 starting point.
-- users is done for you. In conversations and messages, replace each ____
-- (there are four), then load this file in the SQL Shell with:
--     \i /root/talc/schema.sql
-- Until every ____ is filled in, those two tables fail to create; nothing is half-built.

-- One row per person who uses the app.
CREATE TABLE IF NOT EXISTS users (
    id           UUID        NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
    email        STRING      NOT NULL UNIQUE,
    display_name STRING      NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- One row per chat thread.
CREATE TABLE IF NOT EXISTS conversations (
    id         ____ PRIMARY KEY,  -- Hint: type, NOT NULL and a random default, like users.id
    user_id    UUID        NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    title      STRING      NOT NULL DEFAULT 'New conversation',
    model      STRING      NOT NULL DEFAULT 'talc-stub',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    -- Hint: a user's conversations, newest first. Equality column, then the sort column and direction.
    INDEX conversations_user_recent_idx (____)
);

-- One row per chat turn.
CREATE TABLE IF NOT EXISTS messages (
    id              ____ PRIMARY KEY,  -- Hint: same as conversations.id
    conversation_id UUID        NOT NULL REFERENCES conversations (id) ON DELETE CASCADE,
    role            STRING      NOT NULL CHECK (role IN ('user', 'assistant', 'system', 'tool')),
    content         JSONB       NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    -- Hint: a conversation's messages, oldest first. Add id last so every entry is unique.
    INDEX messages_conversation_idx (____)
);
