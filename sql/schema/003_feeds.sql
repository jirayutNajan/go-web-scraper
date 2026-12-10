-- +goose up
CREATE TABLE feeds (
  id UUID PRIMARY KEY,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP NOT NULL,
  name TEXT NOT NULL,
  url TEXT UNIQUE NOT NULL,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE
  -- ON DELETE CASCADE => if user is deleted all the feed that references to user is all delete too
);

-- +goose down
DROP TABLE feeds;
