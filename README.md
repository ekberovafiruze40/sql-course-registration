# Tələbələrin Kurslara Qeydiyyatı — Verilənlər Bazası Layihəsi (SQL)

## 1. Layihə haqqında ümumi məlumat
- **Universitet:** Azərbaycan Texniki Universiteti
- **Semestr:** Payız 2026
- **İstifadə olunan verilənlər bazası sistemi (DBMS):** PostgreSQL
- **İstifadə olunan alətlər və texnologiyalar:** PostgreSQL, pgAdmin 4, `psql` (CLI), Python (`generate_erd.py`), Git, GitHub
- **Məqsəd:** İlkin olaraq tək, normallaşdırılmamış cədvəldə saxlanılan universitet qeydiyyat məlumatlarının `1NF → 2NF → 3NF` qaydaları ilə normallaşdırılması, 6 cədvəldən ibarət relyasiyalı verilənlər bazası sxeminin qurulması, məlumat bütövlüyünün təmin edilməsi və analitik/dəyişiklik SQL sorğularının (`Q1–Q12`) yazılması.

## 2. İlkin problem və üç anomaliya
Universitetin Qeydiyyat ofisində bütün məlumatlar (tələbənin adı, e-poçtu, vergüllə ayrılmış telefon nömrələri, kursun adı, krediti, fakültəsi, yerləşdiyi bina, müəllim və qiymət) tək böyük cədvəldə saxlanılırdı. Bu struktur aşağıdakı üç əsas anomaliyaya səbəb olurdu:
1. **Daxil etmə anomaliyası (Insertion Anomaly):** Heç bir tələbə yazılmamış yeni bir kursu və ya yeni fakültəni bazaya əlavə etmək mümkün olmurdu.
2. **Yeniləmə anomaliyası (Update Anomaly):** Hər hansı bir fakültənin binası və ya müəllim məlumatı dəyişdikdə onlarla sətirdə əl ilə düzəliş etmək tələb olunurdu; bir sətir unudulduqda məlumat ziddiyyəti yaranırdı.
3. **Silmə anomaliyası (Deletion Anomaly):** Kursda qeydiyyatda olan sonuncu tələbə silindikdə, kursun özü haqqında məlumatlar da bazadan tamamilə itirdi.

## 3. Normallaşdırma prosesi (`1NF → 2NF → 3NF`)
- **1NF (Birinci Normal Forma):** Eyni xanada vergüllə ayrılmış telefon nömrələri atomar dəyərlərə bölünərək ayrıca `student_phones` cədvəlinə çıxarıldı (`UNIQUE (student_id, phone_number)`).
- **2NF (İkinci Normal Forma):** Mürəkkəb açarın yalnız bir hissəsindən asılı olan (qismən asılı) atributlar ayrıldı. Tələbə məlumatları `students`, kurs məlumatları `courses` cədvəlinə köçürüldü; `enrollments` cədvəlində yalnız qeydiyyat, semestr və qiymət saxlanıldı.
- **3NF (Üçüncü Normal Forma):** Tranzitiv asılılıqlar aradan qaldırıldı. Fakültə adı və binası `departments` cədvəlinə ayrıldı; `instructors` və `courses` cədvəlləri fakültəyə yalnız `dept_id` xarici açarı ilə istinad edir.

## 4. Verilənlər bazası strukturu (3NF sxemi)

| Cədvəl adı | Əsas açar (PK) | Xarici açarlar (FK) | Təyinatı |
| --- | --- | --- | --- |
| `departments` | `dept_id` | — | Fakültələrin siyahısı və yerləşdikləri binalar |
| `instructors` | `instructor_id` | `dept_id` | Müəllimlər və aid olduqları fakültə |
| `students` | `student_id` | — | Tələbələrin ad, soyad və unikal e-poçt ünvanları |
| `student_phones` | `phone_id` | `student_id` | Tələbələrin telefon nömrələri (`1:N` əlaqə) |
| `courses` | `course_code` | `dept_id`, `instructor_id` | Kurslar (kod, ad, kredit, fakültə və müəllim) |
| `enrollments` | `enrollment_id` | `student_id`, `course_code` | `students` və `courses` arasında `M:N` əlaqəni həll edən körpü cədvəl (semestr və qiymət) |

## 5. Məlumat bütövlüyü və məhdudiyyətlər (`schema.sql`)
- **`PRIMARY KEY` & `FOREIGN KEY`:** Bütün cədvəllər arasında referensial tamlıq təmin olunub.
- **`UNIQUE`:** Tələbə e-poçt ünvanlarının, təkrar telefon nömrələrinin və eyni semestrdə eyni tələbənin eyni kursa ikinci dəfə yazılmasının (`UNIQUE (student_id, course_code, semester)`) qarşısı alınıb.
- **`CHECK`:** Kurs kreditləri (`1–6` aralığı) və imtahan qiymətləri (`0–100` aralığı) üzrə məntiq yoxlaması əlavə edilib.
- **`NOT NULL`:** Vacib sahələrin boş buraxılması bloklanıb.
- **`ON DELETE CASCADE`:** Tələbə və ya kurs silindikdə əlaqəli telefon və qeydiyyat qeydləri avtomatik təmizlənir.

## 6. Repozitoriyanın strukturu
sql-course-registration/
|-- README.md           layihənin ətraflı təsviri, DBMS və icra təlimatı
|-- normalization.pdf   Hissə 1 — anomaliyalar, 1NF → 2NF → 3NF addımları
|-- er_diagram.png      Hissə 2 — son 3NF dizaynının ER diaqramı
|-- generate_erd.py     er_diagram.png faylını avtomatik yaradan Python skripti
|-- schema.sql          Hissə 3 — CREATE TABLE əmrləri, açarlar və məhdudiyyətlər
|-- data.sql            Hissə 4 — nümunə məlumatların daxil edilməsi (INSERT)
|-- queries.sql         Hissə 5 — Q1–Q12 analitik və dəyişiklik SQL sorğuları

## 7. Nümunə məlumatların xülasəsi (`data.sql`)

| Cədvəl | Sətir sayı | Qeyd |
| --- | --- | --- |
| `departments` | 4 | Fakültə və bina məlumatları |
| `instructors` | 6 | Fakültələrə bağlı müəllimlər |
| `students` | 15 | Tələbə siyahısı |
| `courses` | 10 | Müxtəlif kreditli kurslar |
| `enrollments` | 42 | 2 semestr: Payız 2026 və Yaz 2026 |

**Sorğuların sınağı üçün əlavə edilmiş xüsusi hallar:**
- **0 tələbəli kurs:** `MATH102` (*Xətti Cəbr*) kursuna heç bir tələbə qeydiyyatdan keçməyib (`Q6` — `LEFT JOIN` yoxlanışı).
- **0 kurslu tələbə:** `S2026015` (*Nigar Abbasova*) heç bir kursa yazılmayıb.
- **Bir semestrdə 3+ kurs:** `S2026001–S2026005` tələbələri *Payız 2026* semestrində 3 və ya 4 kurs götürür (`Q8` — `HAVING` yoxlanışı).

## 8. SQL sorğularının siyahısı (`queries.sql`)

| № | İstifadə olunan SQL konsepsiyaları | Sorğunun məqsədi |
| --- | --- | --- |
| `Q1` | `SELECT`, `ORDER BY` | Bütün tələbələrin ada görə əlifba sırası ilə göstərilməsi |
| `Q2` | `WHERE` | Krediti 4 və daha çox olan kursların siyahısı |
| `Q3` | `LIKE` | Adı müəyyən hərflə başlayan tələbələrin axtarışı |
| `Q4` | `INNER JOIN` | Qeydiyyatların tələbə, kurs, semestr və qiymətlə birlikdə göstərilməsi |
| `Q5` | `INNER JOIN` | Kursların tədris edən müəllim və aid olduğu fakültə ilə göstərilməsi |
| `Q6` | `LEFT JOIN`, `GROUP BY`, `COUNT` | Hər kursdakı tələbə sayı (0 tələbəsi olan kurslar daxil olmaqla) |
| `Q7` | `GROUP BY`, `HAVING`, `AVG` | Ən azı 3 tələbəsi olan kursların orta qiymətinin hesablanması |
| `Q8` | `WHERE`, `GROUP BY`, `HAVING` | Payız 2026 semestrində 3-dən çox kurs götürən tələbələrin tapılması |
| `Q9` | Alt sorğu (`Subquery`), `AVG` | Orta qiyməti ümumi ortalamadan yüksək olan tələbələrin siyahısı |
| `Q10` | `JOIN`, `GROUP BY`, `SUM`, `ORDER BY` | Payız 2026 semestrində hər tələbənin ümumi kredit yükü (çoxdan aza) |
| `Q11` | `UPDATE` | Səhv daxil edilmiş tələbə qiymətinin düzəldilməsi (`UNIQUE` üçlüyü ilə) |
| `Q12` | `DELETE` | Kursdan çıxan tələbənin qeydiyyat sətrinin silinməsi (`enrollments`) |

> **Xəbərdarlıq:** `Q11` və `Q12` sorğuları verilənləri dəyişdirir. Bazanı ilkin vəziyyətinə qaytarmaq üçün `schema.sql` və `data.sql` fayllarını yenidən icra edin.

## 9. İşlədilmə ardıcıllığı
Boş verilənlər bazasında SQL skriptləri mütləq bu ardıcıllıqla icra edilməlidir:
`schema.sql` → `data.sql` → `queries.sql`

`schema.sql` faylı əvvəlində cədvəlləri `DROP TABLE IF EXISTS` ilə düzgün ardıcıllıqda sildiyi üçün bütün ardıcıllığı bazanı sıfırlayaraq istənilən qədər təkrar işlətmək mümkündür.

### Variant 1 — pgAdmin 4 (qrafik interfeys)
1. **Databases** üzərində sağ klik → **Create** → **Database…** → ad olaraq `course_registration` yazın və **Save** basın.
2. Yaradılan `course_registration` bazasını seçin → **Tools** → **Query Tool**.
3. **Open File** düyməsi ilə əvvəlcə `schema.sql` faylını açın və **Execute (F5)** basın.
4. Eyni qayda ilə növbə ilə `data.sql`, daha sonra `queries.sql` faylını açıb icra edin.
5. `queries.sql` faylında hər bir sorğunun nəticəsini ayrıca görmək üçün istədiyiniz sorğunu siçanla seçib (**highlight**) `F5` basın.

### Variant 2 — `psql` (komanda sətri)

```bash
createdb -U postgres course_registration
psql -U postgres -d course_registration -f schema.sql
psql -U postgres -d course_registration -f data.sql
psql -U postgres -d course_registration -f queries.sql
```

> **Qeyd (Windows istifadəçiləri üçün):** Azərbaycan əlifbasındakı hərflərin (`ə, ğ, ı, ş, ç, ö, ü`) düzgün oxunması üçün SQL Shell (`psql`) daxilində əvvəlcə `\encoding UTF8` əmrini icra edin, sonra faylları `\i 'C:/yol/schema.sql'` formatında işlədin.

## 10. Git və GitHub iş axını
Layihə mərhələli şəkildə versiya nəzarəti altında hazırlanıb:
git add <fayl_adi>
git commit -m "Aydın commit mesajı"
git push origin main

