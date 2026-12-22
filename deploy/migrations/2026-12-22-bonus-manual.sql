-- 賞与の控除（健保・子育て支援金・厚年・雇用保険・所得税）を1件ずつ手で直せるようにする（足すだけ。前の版に戻しても動く）
-- 同じ日に足した skip_employment_insurance は使わなくなったが、前の版が起動時に確かめるので残してある
ALTER TABLE bonus_payments ADD COLUMN IF NOT EXISTS manual_amounts text;
CREATE TABLE IF NOT EXISTS schema_migrations (name text PRIMARY KEY, applied_at timestamp NOT NULL DEFAULT now());
INSERT INTO schema_migrations (name) VALUES ('2026-12-22-bonus-manual.sql') ON CONFLICT DO NOTHING;
