-- 賞与ごとに「雇用保険を引かない」を選べるようにする（足すだけ。前の版に戻しても動く）
ALTER TABLE bonus_payments ADD COLUMN IF NOT EXISTS skip_employment_insurance boolean NOT NULL DEFAULT false;
CREATE TABLE IF NOT EXISTS schema_migrations (name text PRIMARY KEY, applied_at timestamp NOT NULL DEFAULT now());
INSERT INTO schema_migrations (name) VALUES ('2026-12-22-bonus-skip-ei.sql') ON CONFLICT DO NOTHING;
