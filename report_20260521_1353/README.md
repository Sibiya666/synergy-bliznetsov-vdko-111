# Отчёт по практике ПМ.02 — Вариант 10 (МФЦ)

**Профессия:** 09.01.05 Оператор технической поддержки
**Дата сбора:** 2026-05-21
**Стенд:** Ubuntu 22.04.5 LTS в VirtualBox (Windows-хост), запуск Ansible на localhost
**База данных:** PostgreSQL 14.22 → БД `corpdata_10`, 5 пользователей `client01..client05`
**Предметная таблица:** `applications` (заявления граждан МФЦ: applicant / service / status / accepted_at)

---

## Структура отчёта

| Папка | Содержание | Профессиональные компетенции |
|-------|------------|------------------------------|
| `01-system/` | `top`, `free`, `df`, `ss`, `vmstat`, `journalctl`, `lshw` — слепок системы | ПК 2.4 |
| `02-database/` | `pg_dump` (schema + data), список БД и ролей, схемы и права на таблицы, содержимое | ПК 2.1, ПК 2.3 |
| `03-network-security/` | `pg_hba.conf`, тюнинг PostgreSQL, `ufw status`, `sysctl` hardening, sshd, политика паролей, PAM | ПК 2.2, ПК 2.3 |
| `04-monitoring/` | node_exporter: systemd-юнит, статус, полный дамп `/metrics` и выборка ключевых | ПК 2.4 |
| `05-rights-matrix/` | Скрипт + лог тестирования матрицы прав на `clients` и `applications` от имени client01..client05 | ПК 2.1, ПК 2.3 |
| `06-deployment/` | Логи `make up` / `make smoke`, использованные inventory/group_vars/init_extra.sql, версии инструментов | ПК 2.1, ПК 2.2 |

---

## Профессиональные компетенции

### ПК 2.1 — Установка и настройка системного и прикладного ПО
- Установлен PostgreSQL 14 (`06-deployment/versions.txt`)
- Создана БД `corpdata_10` в UTF-8 с template0 (`02-database/databases.txt`, `pg_dump_full.sql`)
- Созданы 5 ролей приложения с паролями (`02-database/users_du.txt`)
- Применена общая схема (`clients`) и вариантная схема МФЦ (`applications`) — см. `02-database/pg_dump_schema.sql`
- Выданы дифференцированные права по матрице (см. `02-database/privs_*.txt` и `05-rights-matrix/test_matrix.log`)

### ПК 2.2 — Проверка установки и функционирования
- `make smoke` прошёл успешно: `06-deployment/make_smoke.log`
- node_exporter отдаёт метрики на :9100/metrics (`04-monitoring/metrics_full.txt`)
- PostgreSQL слушает 5432 (`01-system/perf_*/listen_ports.txt`)
- ufw активен, разрешены порты 22 / 5432 / 9100 / 9090 (`03-network-security/ufw_status.txt`)

### ПК 2.3 — Базовые параметры ПО (учёт, мониторинг, защита от НСД)
- pg_hba.conf — авторизация только scram-sha-256, локальные сети ограничены (`03-network-security/pg_hba.conf`)
- PostgreSQL: `password_encryption = scram-sha-256`, лог подключений включён (`03-network-security/postgres_tuning.conf`)
- sysctl hardening: rp_filter, syncookies, log_martians, kptr_restrict и т.п. (`03-network-security/sysctl_hardening.txt`)
- sshd: `PermitRootLogin no`, `PermitEmptyPasswords no` (`03-network-security/sshd_relevant.txt`)
- Политика паролей: PASS_MAX_DAYS=90, PASS_MIN_DAYS=7, PASS_WARN_AGE=14 (`03-network-security/login_defs.txt`)
- PAM: `pam_pwquality` для проверки качества паролей (`03-network-security/pam_common_password.txt`)
- Матрица прав на БД работает на 100% (см. ниже) — `05-rights-matrix/`

### ПК 2.4 — Мониторинг производительности и защищённости
- node_exporter v1.x запущен на :9100 (`04-monitoring/node_exporter_status.txt`)
- Снят слепок производительности: top по CPU/RAM, vmstat, df, listening ports (`01-system/perf_*/`)
- Ключевые метрики экспортёра — `04-monitoring/metrics_key.txt`
- Журнал ошибок системы за 48 часов — `01-system/perf_*/diag_journal.log`

---

## Матрица прав варианта 10 — результат

Полный лог: `05-rights-matrix/test_matrix.log`. Тест прогоняется как скрипт `test_matrix.sh` от каждого client01..05 по 4 операциям × 2 таблицы — 40 проверок, все совпадают с ожиданиями:

| Пользователь | clients     | applications | Расшифровка                    |
|--------------|-------------|--------------|--------------------------------|
| client01     | SELECT+INSERT | SELECT+INSERT | приём заявлений МФЦ            |
| client02     | SELECT+INSERT | SELECT+INSERT | приём заявлений (второе окно)  |
| client03     | SELECT      | SELECT       | аналитик / только чтение       |
| client04     | SELECT+UPDATE | SELECT+UPDATE | оператор изменения статусов   |
| client05     | SELECT+DELETE | SELECT+DELETE | архивариус (удаление архивов)  |

Все попытки превысить права упёрлись в PostgreSQL-ошибку `permission denied for table ...`.

---

## Что и как было развёрнуто

```bash
cd /home/sibiya/practika/VKIP.PP.PM.02-projectWork
make deps        # ansible-galaxy collection install -r requirements.yml
make ping        # localhost | SUCCESS => ping: pong
make syntax      # синтакс-проверка playbooks/site.yml
make up          # playbooks/site.yml — common, network, security, postgres, monitoring
make smoke       # playbooks/smoke.yml — пост-проверка
```

Использованные конфиги (копии в `06-deployment/`):
- `hosts.ini` — inventory: `localhost ansible_connection=local ansible_become=true`
- `group_vars_all.yml` — переменные варианта 10 (db_name, db_clients, postgres_version=14, firewall_allow_lan_ports)
- `init_extra.sql` — SQL-скрипт варианта (таблица applications + права)
- `ansible.cfg` — pipelining, fact_caching, stdout_callback=default+yaml

## Известные правки относительно «коробочной» поставки стенда

1. `db_engine: "postgresql"` → `"postgres"` — иначе условие `when: db_engine == "postgres"` в `playbooks/site.yml` не срабатывает и роль postgres скипается.
2. `postgres_version: 14` — Ubuntu 22.04 не содержит `postgresql-16` в стандартных репозиториях (дефолт роли — 16).
3. В `db_clients[*].grants` убраны пробелы после запятых (`"SELECT,INSERT"`) — модуль `community.postgresql.postgresql_privs` 4.2.0 не нормализует пробелы и ругается на ` INSERT`.
4. `db_init_extra` указывает на `/tmp/init_extra_10.sql` — `psql` запускается от пользователя `postgres`, у которого нет прав читать `/home/sibiya/...`.
5. В `playbooks/smoke.yml` ассерт переписан под Ubuntu: ищется любой `postgresql(@.*)?\.service` в состоянии `running` (на Ubuntu основной `postgresql.service` — wrapper в состоянии `exited`, реальный демон — `postgresql@14-main.service`).
6. `ansible.cfg`: `stdout_callback = yaml` → `default` + `callback_result_format = yaml` (в `community.general 13.0.0` старый callback удалён).
7. `LANG=en_US` → `C.UTF-8` (в `~/.bashrc`) — Ansible 2.17 не работает в ISO8859-1.
8. NOPASSWD для пользователя `sibiya` в `/etc/sudoers.d/sibiya-nopasswd` (учебный стенд).

---
