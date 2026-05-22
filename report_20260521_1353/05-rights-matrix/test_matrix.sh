#!/usr/bin/env bash
# Тест матрицы прав для варианта 10 (МФЦ).
# Каждый клиент пытается выполнить SELECT/INSERT/UPDATE/DELETE на таблицах
# clients и applications. Все изменения откатываются (BEGIN; ...; ROLLBACK;),
# чтобы данные в БД не пострадали.
#
# Ожидаемая матрица (init_extra.sql + роль postgres):
#   client01,02 → SELECT, INSERT
#   client03    → SELECT
#   client04    → SELECT, UPDATE
#   client05    → SELECT, DELETE
#
# Для каждой попытки выводится: client / operation / table / RESULT (OK|DENIED).

set -u
DB="corpdata_10"
HOST="127.0.0.1"

declare -A PASSWORDS=(
  [client01]='P@ss-word#1A'
  [client02]='P@ss-word#2B'
  [client03]='P@ss-word#3C'
  [client04]='P@ss-word#4D'
  [client05]='P@ss-word#5E'
)

run_query() {
  local user="$1" pass="$2" table="$3" op="$4" sql="$5"
  local out
  out=$(PGPASSWORD="$pass" psql -h "$HOST" -U "$user" -d "$DB" \
        -v ON_ERROR_STOP=1 -tA -c "$sql" 2>&1)
  local rc=$?
  if [[ $rc -eq 0 ]]; then
    printf "  %-9s %-6s on %-12s : OK\n" "$user" "$op" "$table"
  else
    local first
    first=$(echo "$out" | head -1)
    printf "  %-9s %-6s on %-12s : DENIED  (%s)\n" "$user" "$op" "$table" "$first"
  fi
}

printf "=== Test rights matrix for variant 10 (MFC) — $(date -Iseconds) ===\n\n"
printf "Connection: psql -h %s -U <client> -d %s (scram-sha-256)\n\n" "$HOST" "$DB"

for user in client01 client02 client03 client04 client05; do
  pass="${PASSWORDS[$user]}"
  echo "--- $user ---"
  for table in clients applications; do
    run_query "$user" "$pass" "$table" SELECT "SELECT count(*) FROM $table;"
    run_query "$user" "$pass" "$table" INSERT \
      "BEGIN; INSERT INTO $table ($([ "$table" = clients ] && echo 'name, email' || echo 'applicant, service')) VALUES ('TEST_RIGHTS', 'matrix probe'); ROLLBACK;"
    run_query "$user" "$pass" "$table" UPDATE \
      "BEGIN; UPDATE $table SET $([ "$table" = clients ] && echo "name='TEST_RIGHTS'" || echo "status='TEST_RIGHTS'") WHERE id = (SELECT id FROM $table ORDER BY id LIMIT 1); ROLLBACK;"
    run_query "$user" "$pass" "$table" DELETE \
      "BEGIN; DELETE FROM $table WHERE id = (SELECT id FROM $table ORDER BY id LIMIT 1); ROLLBACK;"
  done
  echo
done

echo "=== Expected:"
cat <<'EOF'
  client01: SELECT, INSERT  → OK; UPDATE, DELETE → DENIED
  client02: SELECT, INSERT  → OK; UPDATE, DELETE → DENIED
  client03: SELECT          → OK; INSERT, UPDATE, DELETE → DENIED
  client04: SELECT, UPDATE  → OK; INSERT, DELETE         → DENIED
  client05: SELECT, DELETE  → OK; INSERT, UPDATE         → DENIED
EOF
