-- Hypomnema MCP auth and audit
CREATE TABLE IF NOT EXISTS hypomnema_mcp_tokens (
  token_hash TEXT PRIMARY KEY,
  instance_id TEXT,
  scopes TEXT NOT NULL DEFAULT 'read',
  created_by TEXT,
  created_at INTEGER NOT NULL,
  revoked_at INTEGER,
  last_used_at INTEGER
);

CREATE TABLE IF NOT EXISTS hypomnema_audit_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  bundle_id TEXT,
  action TEXT NOT NULL,
  actor TEXT,
  detail TEXT,
  ts INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_hypomnema_audit_bundle ON hypomnema_audit_log(bundle_id, ts DESC);
