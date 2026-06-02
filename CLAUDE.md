# CLAUDE.md — Kredit Riskini ML bilan Baholash Tizimi (Diplom loyihasi)

> Bu fayl Claude Code uchun loyihaning to'liq spetsifikatsiyasi va yo'l xaritasi.
> Loyiha **butunlay offline** ishlaydi. Backend sifatida **faqat telefon xotirasi**
> (SQLite/lokal fayllar) ishlatiladi. Hech qanday server, API yoki internet yo'q.

---

## 1. LOYIHA HAQIDA

**Mavzu:** Machine Learning algoritmlari bilan kredit riskini baholash tizimini ishlab chiqish.

**Maqsad:** Bank va moliya muassasalari xodimlari uchun mobil ilova. Ilova mijozning
kredit tarixi, daromadi va boshqa omillarini tahlil qilib, **Random Forest, SVM va
Neural Network** algoritmlari yordamida kredit riskini baholaydi, kredit berish
to'g'risida avtomatik tavsiya beradi va riskni kamaytirish choralarini taklif qiladi.

**Diplom darajasidagi talablar:**
- Uchta ML algoritmi alohida ishlashi va natijalari taqqoslanishi kerak (ensemble ham).
- Model metrikalari ko'rsatilishi: accuracy, precision, recall, F1, ROC-AUC, confusion matrix.
- Feature importance (qaysi omil qarorga qancha ta'sir qilgani) vizualizatsiya qilinishi.
- Tizim natijani **tushuntirishi** kerak (explainability), nafaqat raqam berishi.
- PDF hisobot generatsiyasi (offline).
- Ko'p ekranli, professional UI, real bankdagi jarayonni taqlid qiladigan funksionallik.

---

## 2. TEXNOLOGIYALAR STEKI

| Qatlam | Texnologiya | Sabab |
|---|---|---|
| Framework | **Flutter (Dart)** | Kross-platforma, offline |
| State management | **Riverpod** | Toza, testlanadigan, zamonaviy |
| Lokal DB (backend) | **Drift (SQLite ustida)** | Type-safe, reaktiv, relyatsion ma'lumot uchun |
| ML inferensiya | **Toza Dart** (asosiy) / TFLite (NN uchun ixtiyoriy) | To'liq offline, native runtime'siz |
| Grafiklar | **fl_chart** | Risk taqsimoti, ROC, gauge, feature importance |
| PDF hisobot | **pdf** + **printing** | Offline hisobot generatsiyasi |
| Lokalizatsiya | **flutter_localizations** + **intl** | O'zbek / Rus / Ingliz |
| Routing | **go_router** | Deklarativ navigatsiya |
| Model training (alohida) | **Python**: scikit-learn, numpy, pandas, matplotlib | Modellarni o'qitish (ilova ichida emas) |

**MUHIM:** Modellar Python'da OLDINDAN o'qitiladi. Ilova faqat tayyor model
parametrlarini (JSON asset) yuklab, inferensiya qiladi. Telefonda training YO'Q.

---

## 3. ARXITEKTURA (Clean Architecture)

Loyiha qatlamlarga ajratiladi. Papka tuzilishi:

```
lib/
  core/
    constants/          # ranglar, o'lchamlar, risk chegaralari
    theme/              # app theme (brand rang: #2563EB)
    utils/              # formatlash, validatsiya, extension'lar
    errors/             # Failure / Exception klasslari
  data/
    datasources/
      local/            # Drift DB, DAO'lar
    models/             # DTO / DB modellari
    repositories/       # repository implementatsiyalari
  domain/
    entities/           # Client, LoanApplication, Assessment, ...
    repositories/       # abstrakt repository interfeyslari
    usecases/           # AssessCreditRisk, CreateClient, GenerateReport, ...
  ml/
    models/             # JSON parametr yuklovchilar (RF, SVM, NN)
    inference/          # toza Dart inferensiya dvigatellari
    preprocessing/      # StandardScaler, encoder (Python bilan IDENTIK)
    explainability/     # feature importance, qaror tushuntirishi
  presentation/
    screens/            # har bir ekran
    widgets/            # qayta ishlatiladigan widgetlar
    providers/          # Riverpod provider'lar
  l10n/                 # lokalizatsiya fayllari
  main.dart

assets/
  models/               # rf_model.json, svm_model.json, nn_model.json, scaler.json
  seed/                 # demo ma'lumotlar (CSV)

ml_training/            # PYTHON qismi (ilovaga kirmaydi, diplomga asos)
  notebooks/            # Jupyter: EDA, training, evaluation
  data/                 # dataset (German Credit / Give Me Some Credit)
  export/               # JSON eksport skriptlari
  requirements.txt
```

---

## 4. MA'LUMOTLAR MODELI (SQLite jadvallari, Drift orqali)

### `clients` — mijozlar
- id (PK), full_name, birth_date, gender, marital_status, dependents_count,
  education_level, employment_status, employment_years, region, phone, created_at

### `financial_profiles` — moliyaviy ma'lumot
- id (PK), client_id (FK), monthly_income, monthly_expenses, existing_debt,
  savings, assets_value, has_property (bool), has_car (bool),
  debt_to_income_ratio (hisoblanadi), updated_at

### `credit_histories` — kredit tarixi
- id (PK), client_id (FK), previous_loans_count, defaults_count,
  late_payments_count, max_delay_days, current_credit_score,
  total_credit_used, oldest_account_years

### `loan_applications` — kredit arizalari
- id (PK), client_id (FK), amount, term_months, purpose, interest_rate,
  application_date, status (pending/assessed/approved/rejected)

### `assessments` — baholash natijalari
- id (PK), application_id (FK), model_type (rf/svm/nn/ensemble),
  risk_probability (0..1), risk_score (0..100), risk_category (low/medium/high),
  decision (approve/review/reject), confidence, created_at

### `assessment_factors` — qarorga ta'sir qilgan omillar (explainability)
- id (PK), assessment_id (FK), factor_name, factor_value, impact_weight, direction (+/-)

### `recommendations` — tavsiyalar va risk kamaytirish choralari
- id (PK), assessment_id (FK), recommendation_text, mitigation_measure, priority

### `model_metadata` — model haqida ma'lumot
- id (PK), model_type, version, accuracy, precision, recall, f1, roc_auc,
  trained_at, features_count

> Barcha FK'larda `ON DELETE CASCADE`. Drift'da reaktiv `Stream` query'lar ishlatilsin.

---

## 5. ML QISMI — ENG MUHIM

### 5.1. Python training pipeline (`ml_training/`)
1. **Dataset:** German Credit Data (1000 yozuv, 20 feature) yoki "Give Me Some Credit".
   Agar yuklab bo'lmasa — realistik **sintetik** dataset generatsiya qilish skripti yoz.
2. **EDA + feature engineering:** debt_to_income_ratio, employment_stability,
   credit_utilization, age, loan_to_income kabi feature'lar.
3. **Preprocessing:** kategorik feature'larni encode qilish (label/one-hot),
   `StandardScaler` bilan normallashtirish. **Scaler parametrlari (mean, scale) saqlanadi.**
4. **3 ta model o'qitish:**
   - `RandomForestClassifier`
   - `SVC(kernel='rbf', probability=True)`
   - Neural Network (`MLPClassifier` yoki kichik Keras modeli)
5. **Baholash:** accuracy, precision, recall, F1, ROC-AUC, confusion matrix —
   har bir model uchun, va matplotlib grafiklar (diplomga rasm bo'ladi).
6. **Eksport (`export/`):** har bir modelni JSON'ga aylantirish:

   - **Random Forest → `rf_model.json`:** har bir daraxt = node'lar massivi
     `{feature_index, threshold, left, right, value/class_probabilities}`.
     (sklearn `tree_.feature`, `tree_.threshold`, `tree_.children_left/right`, `tree_.value`).
   - **SVM → `svm_model.json`:** `support_vectors`, `dual_coef`, `intercept`,
     `gamma`, kernel turi.
   - **NN → `nn_model.json`:** har qatlam uchun `weights`, `biases`, `activation`.
   - **Scaler → `scaler.json`:** `mean[]`, `scale[]`, feature tartibi, encoder map'lari.
   - **Metadata → har model accuracy/metrikalari** `model_metadata` ga seed qilinadi.

### 5.2. Toza Dart inferensiya (`lib/ml/inference/`)
Python'dagi preprocessing AYNAN takrorlanishi shart, aks holda natija noto'g'ri bo'ladi.

- **`preprocessing/scaler.dart`:** `scaled = (x - mean) / scale`; encoder'lar bilan
  kategorik qiymatlarni raqamga aylantirish.
- **`inference/random_forest.dart`:** har daraxtni traversal qilish
  (feature[i] <= threshold ? left : right), barglardagi ehtimolliklarni o'rtacha olish.
- **`inference/svm.dart`:** RBF kernel: `K = exp(-gamma * ||x - sv||^2)`,
  decision = `Σ dual_coef_i * K(x, sv_i) + intercept`, sigmoid bilan ehtimollikka.
- **`inference/neural_network.dart`:** forward pass — matmul + bias + activation
  (ReLU yashirin qatlamlar, sigmoid/softmax oxirgi qatlam).
- **`inference/ensemble.dart`:** 3 model ehtimolligini birlashtirish (o'rtacha yoki
  vaznli ovoz berish).

### 5.3. Explainability (`lib/ml/explainability/`)
- Random Forest feature_importances'dan foydalanib qaysi omil qancha ta'sir qilganini ko'rsatish.
- Har bir baholash uchun `assessment_factors` jadvaliga eng muhim 5-7 omilni yozish.
- Bu UI'da "Nega bu qaror?" bo'limida vizualizatsiya qilinadi.

### 5.4. Risk va tavsiya logikasi
- Risk kategoriyasi: probability < 0.3 → **Low**, 0.3–0.6 → **Medium**, > 0.6 → **High**
  (chegaralar Settings'dan o'zgartiriladigan bo'lsin).
- Qaror: Low → approve, Medium → review (qo'lda ko'rib chiqish), High → reject.
- Tavsiyalar generatori: yuqori risk omillariga qarab matn tavsiyalar
  (masalan: "Daromad/qarz nisbati yuqori — kredit summasini kamaytiring yoki kafil talab qiling").

---

## 6. EKRANLAR VA FUNKSIYALAR

1. **Auth (offline)** — PIN/parol bilan kirish (lokal, hash qilingan).
2. **Dashboard** — umumiy statistika, portfel risk taqsimoti (pie/bar chart),
   so'nggi baholashlar, tez amallar.
3. **Mijozlar (Clients)** — ro'yxat, qidiruv, filter, CRUD, mijoz detali.
4. **Yangi baholash** — ko'p bosqichli forma (stepper):
   - 1-qadam: shaxsiy ma'lumotlar
   - 2-qadam: moliyaviy profil
   - 3-qadam: kredit tarixi
   - 4-qadam: kredit shartlari (summa, muddat, maqsad)
5. **Natija ekrani** — risk score (gauge), kategoriya, ehtimollik, qaror tavsiyasi,
   ta'sir qiluvchi omillar (feature importance bar), risk kamaytirish tavsiyalari.
6. **Modellar taqqoslash** — 3 algoritm natijasi yonma-yon, metrikalari, ensemble.
7. **Model statistikasi** — accuracy/ROC/confusion matrix grafiklari (metadata'dan).
8. **Hisobotlar** — baholashni **PDF** ga eksport; hisobotlar tarixi.
9. **Portfel analitikasi** — agregat risk, taqsimotlar, trend (vaqt bo'yicha chart).
10. **Tarix (History)** — barcha baholashlar, filter (sana, kategoriya, model).
11. **Sozlamalar** — risk chegaralari, default model, til, ma'lumotni backup/eksport (CSV/JSON faylga telefon xotirasiga), import.
12. **Ma'lumot boshqaruvi** — demo (seed) ma'lumot yuklash, eksport/import.

---

## 7. KOD QOIDALARI (Conventions)

- Dart `analysis_options.yaml` qat'iy lint bilan; har commitda `flutter analyze` toza bo'lsin.
- Har bir feature uchun: entity → repository interfeysi → usecase → provider → UI.
- Magic number yo'q — `core/constants` da. Ranglar `core/theme` da (brand: `#2563EB`).
- Barcha matnlar `l10n` orqali (hardcode qilingan string yo'q).
- Modellar va inferensiya uchun **unit testlar** yoziladi (Python natijasi bilan solishtiriladi).
- Null-safety to'liq; `late` o'rniga imkon qadar nullable + handle.
- Git: har bosqichda mazmunli commit (masalan `feat: random forest inference engine`).

---

## 8. BOSQICHMA-BOSQICH VAZIFALAR (Roadmap)

Quyidagi bosqichlarni KETMA-KET bajaring. Har bosqich oxirida `flutter analyze` va build toza bo'lishi kerak.

### Bosqich 0 — Setup
- [ ] Flutter loyihasi yaratish, paketlar qo'shish (riverpod, drift, fl_chart, pdf, go_router, intl).
- [ ] Papka tuzilishi (3-bo'lim) yaratish.
- [ ] Theme, ranglar, konstantalar (brand #2563EB).
- [ ] go_router bilan asosiy navigatsiya skeleti.

### Bosqich 1 — Ma'lumotlar bazasi (backend)
- [ ] Drift jadvallari (4-bo'lim) va DAO'lar.
- [ ] Repository interfeyslari + implementatsiyalari.
- [ ] Demo (seed) ma'lumot yuklash (assets/seed CSV dan).
- [ ] CRUD test.

### Bosqich 2 — Python ML pipeline (`ml_training/`)
- [ ] Dataset tayyorlash (yoki sintetik generatsiya).
- [ ] EDA, feature engineering, preprocessing.
- [ ] RF, SVM, NN o'qitish + baholash + grafiklar.
- [ ] JSON eksport skriptlari → `assets/models/` ga nusxalash.
- [ ] `requirements.txt` va README (qanday qayta ishga tushirish).

### Bosqich 3 — Dart ML inferensiya
- [ ] Scaler + encoder (Python bilan identik).
- [ ] Random Forest inferensiya + unit test.
- [ ] SVM inferensiya + unit test.
- [ ] Neural Network inferensiya + unit test.
- [ ] Ensemble + risk/qaror logikasi.
- [ ] Explainability (feature importance, factors).
- [ ] **Tekshirish:** bir nechta namuna kiritmada Dart natijasi Python natijasiga mos kelishi.

### Bosqich 4 — Asosiy UI oqimi
- [ ] Auth (PIN/parol).
- [ ] Dashboard + grafiklar.
- [ ] Mijozlar CRUD ekranlari.
- [ ] Ko'p bosqichli baholash formasi.
- [ ] Natija ekrani (gauge, omillar, tavsiyalar).

### Bosqich 5 — Tahlil va hisobot
- [ ] Modellar taqqoslash ekrani.
- [ ] Model statistikasi (ROC, confusion matrix).
- [ ] Portfel analitikasi.
- [ ] PDF hisobot generatsiyasi.
- [ ] Tarix + filterlar.

### Bosqich 6 — Yakuniy
- [ ] Sozlamalar (chegaralar, til, backup/eksport/import).
- [ ] Lokalizatsiya (UZ/RU/EN).
- [ ] Lint/test tozalash, performance.
- [ ] README + diplom uchun arxitektura diagrammasi tavsifi.

---

## 9. DIPLOM UCHUN ILMIY TALABLAR (esda tuting)

- Python notebook'lar (EDA, training, evaluation grafiklar) — diplomning **amaliy/ilmiy
  qismi** uchun manba. Ularni saqlang va izohlang.
- Uchta algoritm natijalarini taqqoslash jadvali (accuracy/precision/recall/F1/ROC-AUC) —
  diplomda alohida bo'lim bo'ladi.
- Feature importance va explainability — "tizim qanday qaror qabul qiladi" degan savolga
  himoyada javob beradi.
- Ilova butunlay offline ekanini va ma'lumot faqat telefon xotirasida saqlanishini
  arxitektura bo'limida ta'kidlang.

---

## ESLATMA CLAUDE CODE UCHUN
- Internetga chiqmang; barcha kutubxonalar offline ishlasin.
- Har bosqichda `flutter analyze` toza bo'lsin; iloji bo'lsa test yozing.
- Katta fayllarni bo'lib yozing; har feature mustaqil va testlanadigan bo'lsin.
- Python ML qismini `ml_training/` da alohida saqlang — u ilovaga kompilyatsiya qilinmaydi,
  faqat JSON natijalari `assets/models/` ga ko'chiriladi.
