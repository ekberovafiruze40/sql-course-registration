# Tələbələrin Kurslara Qeydiyyatı — Fərdi SQL Layihəsi (Payız 2026)

## Tələbələr

- Firuzə Əkbərova — M2026200626
- Rəhimli Ülvi — M2026200618
- Rəfili Səbahət — M2026200622

## İstifadə olunan verilənlər bazası sistemi (DBMS)

PostgreSQL

## Layihə faylları

- `README.md` — Layihə məlumatları, istifadə olunan DBMS və işlədilmə ardıcıllığı
- `normalization.pdf` — Mövcud cədvəldəki anomaliyalar və 1NF → 2NF → 3NF normallaşdırma addımları
- `er_diagram.png` — 3NF verilənlər bazası sxeminin ER diaqramı
- `generate_erd.py` — `er_diagram.png` ER diaqramını avtomatik yaratmaq üçün istifadə olunan Python skripti
- `schema.sql` — Verilənlər bazası sxemi, açarlar (`PRIMARY KEY`, `FOREIGN KEY`) və məhdudiyyətlər (`NOT NULL`, `UNIQUE`, `CHECK`, təkrar qeydiyyatın qarşısının alınması)
- `data.sql` — Fakültələr, müəllimlər, tələbələr, kurslar və qeydiyyatlar üzrə nümunə məlumatlar (`INSERT`)
- `queries.sql` — `Q1`–`Q12` sorğuları (`SELECT`, sıralama, `LIKE`, `JOIN`/`LEFT JOIN`, `GROUP BY`/`HAVING`, alt sorğu, `UPDATE`, `DELETE`)

## İşlədilmə ardıcıllığı

Boş verilənlər bazasında layihəni icra etmək üçün faylları aşağıdakı ardıcıllıqla işlədin:

1. `schema.sql`
2. `data.sql`
3. `queries.sql`
