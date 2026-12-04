BEGIN;

ALTER TABLE shared_subscriptions
    ADD COLUMN IF NOT EXISTS member_limit INTEGER
    CONSTRAINT ck_shared_subscription_member_limit CHECK (member_limit >= 1);

COMMIT;
