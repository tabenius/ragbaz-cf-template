-- Hypomnema: pre-staged evacuation bundles for cold-start recovery
-- Bundles are stored in R2, metadata in D1.

CREATE TABLE hypomnema_bundles (
  id TEXT PRIMARY KEY,
  instance_id TEXT NOT NULL REFERENCES instances(id),
  key_id TEXT REFERENCES connector_push_keys(key_id),
  name TEXT NOT NULL,
  schema_version TEXT NOT NULL,
  bundle_hash TEXT NOT NULL, -- sha256 hex
  size_bytes INTEGER NOT NULL,
  project_count INTEGER NOT NULL,
  r2_key TEXT NOT NULL,
  content_type TEXT NOT NULL DEFAULT 'application/gzip',
  observed_at INTEGER,
  received_at INTEGER NOT NULL,
  expires_at INTEGER
);

CREATE INDEX idx_hypomnema_bundles_instance ON hypomnema_bundles(instance_id, received_at DESC);
CREATE INDEX idx_hypomnema_bundles_hash ON hypomnema_bundles(bundle_hash);

CREATE TABLE hypomnema_bundle_items (
  bundle_id TEXT NOT NULL REFERENCES hypomnema_bundles(id) ON DELETE CASCADE,
  project_key TEXT NOT NULL,
  worktree TEXT,
  goal TEXT,
  mvh_hash TEXT NOT NULL,
  size_bytes INTEGER NOT NULL,
  last_verified_at INTEGER,
  PRIMARY KEY (bundle_id, project_key)
);
