# Tələbələrin kurslara qeydiyyatı

- **Komanda (3 nəfər):** Seadet Idriszade, Feride Veliyeva, Leman Mirzeyeva
- **İstifadə olunan DBMS:** PostgreSQL (DataGrip ilə sınaqdan keçirilib)

## Layihənin məqsədi
Qeydiyyat ofisinin böyük cədvəli normallaşdırılaraq (1NF → 2NF → 3NF) 6 cədvəlli relyasiyalı verilənlər bazası ilə əvəz edilir: `departments`, `instructors`, `courses`, `students`, `student_phones`, `enrollments`.

## Fayllar
| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Hissə 1 – anomaliyalar, 1NF, 2NF, 3NF addımları |
| `er_diagram.png` | Hissə 2 – 3NF dizaynın ER diaqramı |
| `schema.sql` | Hissə 3 – CREATE TABLE əmrləri (DROP TABLE IF EXISTS ilə başlayır) |
| `data.sql` | Hissə 4 – nümunə məlumatlar (4 fakültə, 6 müəllim, 15 tələbə, 10 kurs, 46 qeydiyyat) |
| `queries.sql` | Hissə 5 – Q1–Q12 sorğuları |

## Necə işlətməli
Boş PostgreSQL bazası yaradın (məsələn, `CREATE DATABASE course_registration;`), ona qoşulun və faylları **bu ardıcıllıqla** işlədin:

1. `schema.sql` – cədvəlləri yaradır
2. `data.sql` – cədvəlləri məlumatla doldurur
3. `queries.sql` – sorğuları işlədir

Komanda sətri ilə:
```
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```
DataGrip-də: hər faylı açıb *Run* (Ctrl+Enter / “Execute”) ilə bütövlükdə işlədin.

> `schema.sql` təkrar işlədilə bilər (əvvəlcə köhnə cədvəllər silinir). `queries.sql`-dəki Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir, ona görə sorğuları yenidən işlətməzdən əvvəl `schema.sql` və `data.sql`-i təkrar işlədin.

## İş bölgüsü
| Üzv | Məsul olduğu hissə | Fayllar |
|---|---|---|
| Seadet Idriszade | Hissə 1 (normallaşdırma), Hissə 2 (ER diaqramı), README | `normalization.pdf`, `er_diagram.png`|
| Feride Veliyeva | Hissə 3 (verilənlər bazasının yaradılması), Hissə 4 (nümunə məlumatlar) | `schema.sql`, `data.sql` |
| Leman Mirzeyeva | Hissə 5 (Q1–Q12 sorğuları) və boş bazada yekun yoxlama | `queries.sql` |
