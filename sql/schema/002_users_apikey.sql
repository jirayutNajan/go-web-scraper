-- +goose Up
ALTER TABLE users ADD COLUMN api_key VARCHAR(64) UNIQUE NOT NULL DEFAULT (
  encode(sha256(random()::text::bytea), 'hex')
);

-- random() => random 0 - 1
-- ::text => convert to string
-- ::bytea => convert to bytearray
-- sha256 => hash
-- enchode(x, 'hex') => convert to hex

-- +goose Down
ALTER TABLE users DROP COLUMN api_key;
