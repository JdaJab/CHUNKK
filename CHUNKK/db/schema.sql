
CREATE TABLE teams (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  invite_code text NOT NULL UNIQUE
);

ALTER TABLE teams ENABLE ROW LEVEL SECURITY;

CREATE TABLE profiles (
  id uuid PRIMARY KEY REFERENCES neon_auth."user" (id),
  name text NOT NULL,
  team_id uuid NOT NULL REFERENCES teams ,
  role text NOT NULL DEFAULT 'worker' CHECK (role IN ('admin', 'worker'))
);

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE TABLE tickets (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  team_id uuid NOT NULL REFERENCES teams (id),
  title text NOT NULL,
  status text NOT NULL DEFAULT 'open'
);

ALTER TABLE tickets ENABLE ROW LEVEL SECURITY;

ALTER  TABLE tickets ADD COLUMN description text;
ALTER  TABLE tickets ADD COLUMN created_by uuid REFERENCES profiles;
ALTER  TABLE tickets ADD COLUMN assignee_id uuid REFERENCES profiles;
ALTER  TABLE tickets ADD COLUMN completed_at TIMESTAMPTZ  DEFAULT NULL;
