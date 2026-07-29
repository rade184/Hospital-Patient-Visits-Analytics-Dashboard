-- لرؤية الجدول
SELECT * FROM patient_visits1;

-- إيقاف وضع الحماية مؤقتاً في حالة عدم قبول التغيير في الجدول
SET SQL_SAFE_UPDATES = 0;

-- تحويل عمود visit_date
UPDATE patient_visits1
SET visit_date = STR_TO_DATE(visit_date, '%d/%m/%Y');

-- تحويل عمود date_of_birth
UPDATE patient_visits1
SET date_of_birth = STR_TO_DATE(date_of_birth, '%d/%m/%Y');

-- تفعيل وضع الحماية تاني
SET SQL_SAFE_UPDATES = 1;

ALTER TABLE patient_visits1
MODIFY COLUMN visit_date DATE,
MODIFY COLUMN date_of_birth DATE;

-- تقسيم المرضى الى فئات
SET SQL_SAFE_UPDATES = 0;

-- تحديث فئات العمر
UPDATE patient_visits1
SET age_group = CASE
    WHEN age < 18 THEN 'من 0 الى 17'
    WHEN age BETWEEN 18 AND 39 THEN 'من 18 الى 39'
    WHEN age BETWEEN 40 AND 64 THEN 'من 40 الى 64'
    WHEN age >= 65 THEN 'اكثر من 65'
    ELSE 'غير محدد'
END;

SET SQL_SAFE_UPDATES = 1;

-- 1. إضافة عمود جديد للعمر الصحيح
ALTER TABLE patient_visits1
ADD COLUMN age INT;

-- 2. حساب العمر الصحيح (من تاريخ الميلاد لتاريخ اليوم)
SET SQL_SAFE_UPDATES = 0;

UPDATE patient_visits1
SET age = TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE());

SET SQL_SAFE_UPDATES = 1;

-- حسبنا عدد الاشخاص في كل فئة عمرية
SELECT
    age_group,
    COUNT(DISTINCT CONCAT(patient_id, '-', date_of_birth)) AS عدد_الأشخاص_الفريدين
FROM patient_visits1
GROUP BY age_group
ORDER BY عدد_الأشخاص_الفريدين DESC;

-- إنشاء جدول المرضى
CREATE TABLE patients AS
SELECT DISTINCT
    patient_id,
    date_of_birth,
    age,
    age_group,
    patient_sex
FROM patient_visits1;

-- إنشاء جدول الزيارات
CREATE TABLE visits1 AS
SELECT
    visit_id,
    patient_id,
    date_of_birth,
    visit_date,
    icd_code,
    patient_sex,
    cpt_code
FROM patient_visits1;

-- تغيير نوع عمود visit_id إلى VARCHAR
ALTER TABLE visits
MODIFY COLUMN visit_id VARCHAR(20);

-- إضافة المفتاح الأساسي
ALTER TABLE visits
ADD PRIMARY KEY (visit_id);

SELECT * FROM patients;
SELECT * FROM visits1;