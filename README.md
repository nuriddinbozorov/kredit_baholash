# Kredit Riskini ML bilan Baholash Tizimi

**Diplom loyihasi** — Machine Learning algoritmlari yordamida kredit riskini baholash mobil ilovasi.

---

## Loyiha haqida

Bank va moliya muassasalari xodimlari uchun **to'liq oflayn** mobil ilova. Mijozning kredit tarixi, daromadi va boshqa omillarini tahlil qilib, uchta ML algoritmi (Random Forest, SVM, Neural Network) yordamida kredit riskini baholaydi.

### Asosiy xususiyatlar

- **3 ta ML algoritmi**: Random Forest, SVM (RBF kernel), Neural Network — har biri mustaqil baholaydi
- **Ensemble**: 3 model natijasini vaznli birlashtirish (ROC-AUC bo'yicha)
- **Explainability**: Feature importance — "nega bu qaror?" savoliga javob
- **Tavsiyalar**: Yuqori risk omillariga qarab konkret choralar
- **PDF hisobot**: Offline, barcha ma'lumotlar bilan
- **To'liq oflayn**: Internet yo'q, barcha ma'lumot faqat qurilma xotirasida (SQLite)
- **3 til**: O'zbek, Rus, Ingliz

---

## Texnologiyalar steki

| Qatlam | Texnologiya |
|--------|-------------|
| Framework | Flutter 3.41+ (Dart 3.11) |
| State management | Riverpod 2.x |
| Lokal DB | Drift (SQLite) |
| ML inferensiya | Toza Dart (JSON parametrlar) |
| Grafiklar | fl_chart |
| PDF hisobot | pdf + printing |
| Navigatsiya | go_router |
| Lokalizatsiya | flutter_localizations + intl |
| ML training | Python: scikit-learn, pandas, numpy, matplotlib |

---

## ML modellari natijalari

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC |
|-------|----------|-----------|--------|----|---------|
| Random Forest | 96.67% | 99.31% | 94.12% | 96.64% | 0.9954 |
| SVM (RBF) | 95.67% | 97.95% | 93.46% | 95.65% | 0.9955 |
| Neural Network | 97.00% | 100.00% | 94.12% | 96.97% | 0.9959 |
| Ensemble | 96.67% | 99.31% | 94.12% | 96.64% | 0.9963 |

> Dataset: 1500 ta sintetik yozuv, 25 ta feature, 80/20 train/test split

---

## Arxitektura (Clean Architecture)

```
lib/
├── core/
│   ├── constants/      # AppConstants — risk chegaralari, model turlari
│   ├── theme/          # AppTheme, AppColors (#2563EB brand)
│   ├── utils/          # Formatters, Validators, PdfGenerator
│   └── errors/         # Failure klasslari
├── data/
│   ├── datasources/local/  # Drift DB, 8 jadval, 6 DAO
│   ├── models/             # Mapper funksiyalari (DB ↔ Domain)
│   └── repositories/       # Repository implementatsiyalari
├── domain/
│   ├── entities/       # Client, Assessment, LoanApplication, ...
│   ├── repositories/   # Abstrakt interfeyslari
│   └── usecases/       # (providers orqali)
├── ml/
│   ├── preprocessing/  # StandardScaler, encoder map'lar
│   ├── inference/      # RF, SVM, NN, Ensemble — toza Dart
│   ├── explainability/ # Feature importance, tavsiyalar
│   └── models/         # JSON model yuklovchi
└── presentation/
    ├── screens/        # 12 ta ekran
    ├── widgets/        # Qayta ishlatiladigan widgetlar
    └── providers/      # Riverpod providers (DI)
```

### ML arxitekturasi

```
Python (ml_training/)
  └── generate_dataset.py   → sintetik dataset (1500 ta)
  └── 01_eda_and_training.py → EDA + RF + SVM + NN o'qitish
  └── JSON eksport:
        rf_model.json  (687 KB) — har bir daraxt node'lari
        svm_model.json (215 KB) — support vectors, dual_coef, gamma
        nn_model.json  (289 KB) — weights, biases, activations
        scaler.json    (  2 KB) — mean, scale, encoder map'lar

Flutter (lib/ml/)
  └── CreditScaler.transform()   → (x - mean) / scale
  └── RandomForestInference      → daraxt traversal
  └── SVMInference               → RBF kernel + sigmoid
  └── NeuralNetworkInference     → forward pass (ReLU + sigmoid)
  └── EnsembleInference          → vaznli o'rtacha
  └── Explainer                  → feature importance + tavsiyalar
```

---

## Ma'lumotlar bazasi (SQLite / Drift)

| Jadval | Tavsif |
|--------|--------|
| `clients` | Mijozlar (shaxsiy ma'lumotlar) |
| `financial_profiles` | Moliyaviy profil (daromad, xarajat, qarz) |
| `credit_histories` | Kredit tarixi (reyting, kechikishlar) |
| `loan_applications` | Kredit arizalari |
| `assessments` | ML baholash natijalari |
| `assessment_factors` | Feature importance omillari |
| `recommendations` | Risk kamaytirish tavsiyalari |
| `model_metadata` | Model metrikalari (accuracy, F1, ROC-AUC) |

> Barcha FK'larda `ON DELETE CASCADE`. Reaktiv `Stream` query'lar.

---

## Ekranlar

1. **Auth** — PIN kod (SHA-256 hash, oflayn)
2. **Dashboard** — Statistika, PieChart, so'nggi baholashlar
3. **Mijozlar** — Ro'yxat, qidiruv, CRUD, detail
4. **Yangi baholash** — 4 bosqichli stepper forma
5. **Natija** — Gauge chart, qaror, feature importance, tavsiyalar
6. **Modellar taqqoslash** — RF / SVM / NN / Ensemble yonma-yon
7. **Model statistikasi** — BarChart, jadval, feature importance
8. **Portfel analitika** — Trend LineChart, taqsimot
9. **PDF hisobot** — Offline generatsiya (printing paketi)
10. **Tarix** — Barcha baholashlar
11. **Sozlamalar** — Risk chegaralari, default model, til, demo data

---

## Ishga tushirish

### ML training (Python)

```bash
cd kredit_baholash

# Kutubxonalarni o'rnatish
pip install -r ml_training/requirements.txt

# Dataset generatsiya + model o'qitish + JSON eksport
python ml_training/notebooks/01_eda_and_training.py
```

> Natija: `assets/models/` papkasiga JSON fayllar yoziladi va `ml_training/plots/` ga grafiklar.

### Flutter ilovasi

```bash
# Paketlarni o'rnatish
flutter pub get

# Kod generatsiyasi (Drift DAO'lar)
dart run build_runner build --delete-conflicting-outputs

# Testlar
flutter test

# Windows uchun build
flutter build windows --release

# Qurilmada ishga tushirish
flutter run
```

---

## Diplom uchun ilmiy qism

- **Notebook'lar**: `ml_training/notebooks/01_eda_and_training.py` — EDA, model training, evaluation grafiklar
- **Grafiklar**: `ml_training/plots/` — ROC egri chiziqlari, confusion matrix, feature importance, metrikalar taqqoslash
- **Taqqoslash jadvali**: RF vs SVM vs NN vs Ensemble (accuracy/precision/recall/F1/ROC-AUC)
- **Explainability**: `lib/ml/explainability/explainer.dart` — "tizim qanday qaror qiladi?" savoliga javob
- **Oflayn**: Barcha ma'lumot faqat qurilma xotirasida, server yo'q

---

## Loyiha tuzilishi

```
kredit_baholash/
├── lib/                    # Flutter/Dart manbalar
├── test/                   # Unit testlar (14 ta)
├── assets/
│   ├── models/             # ML JSON modellari
│   └── seed/               # Demo ma'lumotlar (CSV)
├── ml_training/
│   ├── data/               # Dataset + generator
│   ├── notebooks/          # Training skript
│   ├── plots/              # Grafiklar (diplomga)
│   └── requirements.txt
├── l10n.yaml               # Lokalizatsiya konfiguratsiyasi
└── pubspec.yaml
```
