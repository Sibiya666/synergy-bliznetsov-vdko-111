-- ============================================================================
-- Вариант 10 — МФЦ.
-- Предметная таблица "applications" с правами по матрице client01..client05.
-- ============================================================================

\c corpdata_10

CREATE TABLE IF NOT EXISTS applications (
    id          SERIAL PRIMARY KEY,
    applicant   VARCHAR(200) NOT NULL,
    service     VARCHAR(150) NOT NULL,
    status      VARCHAR(30)  NOT NULL DEFAULT 'new',
    accepted_at TIMESTAMP    NOT NULL DEFAULT now()
);

GRANT SELECT, INSERT  ON applications TO client01, client02;
GRANT SELECT          ON applications TO client03;
GRANT SELECT, UPDATE  ON applications TO client04;
GRANT SELECT, DELETE  ON applications TO client05;

-- если таблица содержит SERIAL — выдаём права на последовательность RW-клиентам
DO $$
DECLARE
    seq_name text;
BEGIN
    SELECT pg_get_serial_sequence('applications', 'id') INTO seq_name;
    IF seq_name IS NOT NULL THEN
        EXECUTE format('GRANT USAGE, SELECT ON SEQUENCE %s TO client01, client02', seq_name);
    END IF;
END$$;
