-- OldWest API — Development Seed Data
-- Run: npm run db:seed

-- Seed users
INSERT INTO users (id, github_username, oldwest_handle, display_name, email, reputation_score)
VALUES
  ('11111111-1111-1111-1111-111111000001', 'alice-dev', 'alice', 'Alice Developer', 'alice@example.com', 2500),
  ('11111111-1111-1111-1111-111111000002', 'bob-builder', 'bob', 'Bob Builder', 'bob@example.com', 1200),
  ('11111111-1111-1111-1111-111111000003', 'carol-contrib', 'carol', 'Carol Contributor', 'carol@example.com', 800)
ON CONFLICT DO NOTHING;

-- Seed communities
INSERT INTO communities (id, slug, name, description, owner_id)
VALUES
  ('22222222-2222-2222-2222-222222000001', 'general', 'General', 'General OldWest discussion', '11111111-1111-1111-1111-111111000001'),
  ('22222222-2222-2222-2222-222222000002', 'dev', 'Developers', 'OldWest development discussion', '11111111-1111-1111-1111-111111000001'),
  ('22222222-2222-2222-2222-222222000003', 'governance', 'Governance', 'Project governance and RFCs', '11111111-1111-1111-1111-111111000002')
ON CONFLICT DO NOTHING;

-- Seed posts
INSERT INTO posts (id, community_id, author_id, title, body, type)
VALUES
  ('33333333-3333-3333-3333-333333000001', '22222222-2222-2222-2222-222222000001', '11111111-1111-1111-1111-111111000001', 'Welcome to OldWest!', 'The open frontier for community-owned platforms.', 'text'),
  ('33333333-3333-3333-3333-333333000002', '22222222-2222-2222-2222-222222000002', '11111111-1111-1111-1111-111111000002', 'Getting started with oldwest-web', 'Clone the repo and run npm install...', 'text')
ON CONFLICT DO NOTHING;

-- Seed donation targets
INSERT INTO donation_targets (target_type, target_id, display_name, description)
VALUES
  ('project', 'oldwest', 'OldWest Project', 'Support the entire OldWest platform'),
  ('repository', 'oldwest-web', 'oldwest-web', 'Support web application development'),
  ('repository', 'oldwest-api', 'oldwest-api', 'Support API development')
ON CONFLICT DO NOTHING;
