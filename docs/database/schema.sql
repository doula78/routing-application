CREATE TABLE IF NOT EXISTS account_application_map (
  id SERIAL PRIMARY KEY,
  account_number VARCHAR(64) NOT NULL,
  application_name VARCHAR(128) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_account_application_map_account
  ON account_application_map(account_number);

CREATE TABLE IF NOT EXISTS application_mq_map (
  id SERIAL PRIMARY KEY,
  application_name VARCHAR(128) NOT NULL,
  mq_queue_name VARCHAR(128) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_application_mq_map_app
  ON application_mq_map(application_name);

CREATE TABLE IF NOT EXISTS message_audit (
  id SERIAL PRIMARY KEY,
  correlation_id UUID NOT NULL,
  step VARCHAR(64) NOT NULL,
  status VARCHAR(32) NOT NULL,
  payload_excerpt TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_message_audit_correlation
  ON message_audit(correlation_id);
