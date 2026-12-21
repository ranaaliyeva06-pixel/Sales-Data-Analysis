# Satış məlumatlarının analizi — müsahibə üçün praktika

Bu qovluqda eyni nümunə satış məlumatları ilə Python, SQL və Excel məşqləri var.

## Fayllar
- `sales.csv` — 100 sifarişdən ibarət əsas dataset.
- `customers.csv` — müştəri cədvəli (JOIN məşqi).
- `products.csv` — məhsul cədvəli (JOIN məşqi).
- `sales_analysis.ipynb` — Python/Pandas analizi.
- `sales_queries.sql` — SQL sorğuları (SQLite sintaksisi).
- `sales_analysis.xlsx` — Excel faylı: xam məlumat, VLOOKUP nümunəsi və region/məhsul üzrə formula əsaslı xülasə və qrafik.

## Necə hazırlaşmalı?
1. `sales_analysis.ipynb` faylını Jupyter Lab və ya Jupyter Notebook-da aç. CSV fayllarını notebook ilə eyni qovluqda saxla. Hüceyrələri yuxarıdan aşağı işə sal.
2. Excel faylında `Sales Data` vərəqini yoxla. `Customer Lookup` vərəqində E3 xanasındakı müştəri ID-sini dəyişərək VLOOKUP nəticəsinə bax. `Summary` vərəqində region və məhsul üzrə xülasə var.
3. SQL faylını oxu. SQL sorğularını işlətmək istəyirsənsə, CSV fayllarını SQLite bazasına `sales`, `customers`, `products` adları ilə import et. Sonra sorğuları ardıcıl icra et.

## Müsahibədə necə təqdim etməli?
Bu materialı “müsahibəyə hazırlıq üçün hazırladığım nümunə praktika layihəsi” kimi təqdim et. Əvvəlki CV-dəki təcrübə kimi göstərmə. Dataset sintetikdir, real şirkət məlumatı deyil.

## Özün cavablandır
- Ümumi satış məbləğini necə hesabladın?
- Hansı regionda satış daha yüksəkdir?
- `GROUP BY` nə edir?
- `JOIN` üçün hansı sütunlardan istifadə etdin?
- `VLOOKUP`-da sonuncu arqument `FALSE` nə deməkdir?
- Pivot Table ilə hansı xülasəni qurmaq olar?

Qeyd: Excel faylında Pivot Table-a bənzər formula əsaslı xülasə və diaqram var; real Pivot Table yaratmaq üçün Excel-də Insert → PivotTable istifadə et.
