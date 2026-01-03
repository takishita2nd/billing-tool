CREATE TABLE IF NOT EXISTS accounts (
  id          BIGSERIAL PRIMARY KEY,
  name        TEXT NOT NULL UNIQUE,
  sort_order  INT NOT NULL DEFAULT 0,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS payments (
  id          BIGSERIAL PRIMARY KEY,
  month       CHAR(7) NOT NULL,           -- 'YYYY-MM'
  due_day     INT NOT NULL CHECK (due_day BETWEEN 1 AND 31),
  title       TEXT NOT NULL,
  amount      INT NOT NULL CHECK (amount >= 0),
  account_id  BIGINT NULL REFERENCES accounts(id),
  paid        BOOLEAN NOT NULL DEFAULT FALSE,
  paid_at     TIMESTAMPTZ NULL,
  memo        TEXT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_payments_month ON payments(month);
CREATE INDEX IF NOT EXISTS idx_payments_month_paid ON payments(month, paid);
CREATE INDEX IF NOT EXISTS idx_payments_account ON payments(account_id);

-- サンプル口座（必要なら消してOK）
INSERT INTO accounts(name, sort_order) VALUES
('北海道銀行', 1),
('楽天銀行', 2),
('セブン銀行', 3),
('ゆうちょ', 4),
('GMOあおぞら銀行', 5),
('PayPay銀行', 6)
ON CONFLICT (name) DO NOTHING;
