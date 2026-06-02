"""
Bosqich 2: EDA, feature engineering, 3 ta model o'qitish, baholash va JSON eksport.
Jupyter notebook o'rniga toza Python script (notebook ham qo'shilgan).

Ishga tushirish:
  cd kredit_baholash
  python ml_training/notebooks/01_eda_and_training.py
"""

import json
import os
import sys

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import seaborn as sns
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import (
    ConfusionMatrixDisplay,
    accuracy_score,
    classification_report,
    f1_score,
    precision_score,
    recall_score,
    roc_auc_score,
    roc_curve,
)
from sklearn.model_selection import train_test_split
from sklearn.neural_network import MLPClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.svm import SVC

# ── Yo'llar ──────────────────────────────────────────────────────────────────
BASE = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA_PATH = os.path.join(BASE, 'ml_training', 'data', 'credit_data.csv')
EXPORT_DIR = os.path.join(BASE, 'assets', 'models')
PLOTS_DIR = os.path.join(BASE, 'ml_training', 'plots')

os.makedirs(PLOTS_DIR, exist_ok=True)
os.makedirs(EXPORT_DIR, exist_ok=True)

# ── 1. Dataset yuklash ────────────────────────────────────────────────────────
print("=" * 60)
print("1. DATASET")
print("=" * 60)

if not os.path.exists(DATA_PATH):
    print("Dataset topilmadi, generatsiya qilinmoqda...")
    sys.path.insert(0, os.path.join(BASE, 'ml_training', 'data'))
    from generate_dataset import generate_dataset
    df = generate_dataset()
    df.to_csv(DATA_PATH, index=False)
else:
    df = pd.read_csv(DATA_PATH)

print(f"Yozuvlar: {len(df)}, Ustunlar: {len(df.columns)}")
print(f"Default nisbati: {df['default'].mean():.2%}")

# ── 2. EDA grafiklar ─────────────────────────────────────────────────────────
print("\n2. EDA grafiklar...")

fig, axes = plt.subplots(2, 3, figsize=(15, 10))
fig.suptitle("Kredit ma'lumotlari — EDA", fontsize=14, fontweight='bold')

axes[0, 0].hist(
    [df[df['default'] == 0]['age'], df[df['default'] == 1]['age']],
    bins=30, label=['Yaxshi', 'Default'], alpha=0.7, color=['#10B981', '#EF4444'],
)
axes[0, 0].set_title("Yosh taqsimoti")
axes[0, 0].legend()

axes[0, 1].hist(
    [df[df['default'] == 0]['monthly_income'] / 1e6,
     df[df['default'] == 1]['monthly_income'] / 1e6],
    bins=30, label=['Yaxshi', 'Default'], alpha=0.7, color=['#10B981', '#EF4444'],
)
axes[0, 1].set_title("Oylik daromad (mln so'm)")
axes[0, 1].legend()

axes[0, 2].hist(
    [df[df['default'] == 0]['debt_to_income_ratio'],
     df[df['default'] == 1]['debt_to_income_ratio']],
    bins=30, label=['Yaxshi', 'Default'], alpha=0.7, color=['#10B981', '#EF4444'],
)
axes[0, 2].set_title("Qarz/daromad nisbati")
axes[0, 2].legend()

axes[1, 0].hist(
    [df[df['default'] == 0]['current_credit_score'],
     df[df['default'] == 1]['current_credit_score']],
    bins=30, label=['Yaxshi', 'Default'], alpha=0.7, color=['#10B981', '#EF4444'],
)
axes[1, 0].set_title("Kredit reytingi")
axes[1, 0].legend()

default_by_edu = df.groupby('education_level')['default'].mean().sort_values()
axes[1, 1].barh(default_by_edu.index, default_by_edu.values, color='#2563EB')
axes[1, 1].set_title("Default nisbati (ta'lim bo'yicha)")
axes[1, 1].set_xlabel("Default ehtimoli")

default_by_emp = df.groupby('employment_status')['default'].mean().sort_values()
axes[1, 2].barh(default_by_emp.index, default_by_emp.values, color='#F59E0B')
axes[1, 2].set_title("Default nisbati (ish holati bo'yicha)")
axes[1, 2].set_xlabel("Default ehtimoli")

plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'eda_overview.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/eda_overview.png")

# Korrelyatsiya matritsasi
numeric_cols = [
    'age', 'monthly_income', 'monthly_expenses', 'existing_debt',
    'savings', 'debt_to_income_ratio', 'current_credit_score',
    'previous_loans_count', 'defaults_count', 'loan_to_income', 'default',
]
plt.figure(figsize=(12, 10))
corr = df[numeric_cols].corr()
sns.heatmap(
    corr, annot=True, fmt='.2f', cmap='RdYlGn',
    center=0, square=True, linewidths=0.5,
)
plt.title("Korrelyatsiya matritsasi", fontsize=14)
plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'correlation_matrix.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/correlation_matrix.png")

# ── 3. Feature'lar ───────────────────────────────────────────────────────────
FEATURE_COLS = [
    'age',
    'monthly_income',
    'monthly_expenses',
    'existing_debt',
    'savings',
    'assets_value',
    'has_property',
    'has_car',
    'debt_to_income_ratio',
    'employment_years',
    'previous_loans_count',
    'defaults_count',
    'late_payments_count',
    'max_delay_days',
    'current_credit_score',
    'total_credit_used',
    'oldest_account_years',
    'loan_amount',
    'term_months',
    'loan_to_income',
    'employment_status_encoded',
    'education_encoded',
    'purpose_encoded',
    'gender_encoded',
    'marital_encoded',
]
TARGET = 'default'

X = df[FEATURE_COLS].values
y = df[TARGET].values

# ── 4. Train/test split va StandardScaler ────────────────────────────────────
print("\n3. Preprocessing...")
SEED = 42
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.20, random_state=SEED, stratify=y,
)

scaler = StandardScaler()
X_train_s = scaler.fit_transform(X_train)
X_test_s = scaler.transform(X_test)

print(f"  Train: {X_train.shape}, Test: {X_test.shape}")
print(f"  Train default nisbati: {y_train.mean():.2%}")

# ── 5. Modellarni o'qitish ────────────────────────────────────────────────────
print("\n4. Modellar o'qitilmoqda...")

# Random Forest
rf = RandomForestClassifier(
    n_estimators=100,
    max_depth=12,
    min_samples_split=5,
    min_samples_leaf=2,
    class_weight='balanced',
    random_state=SEED,
    n_jobs=-1,
)
rf.fit(X_train_s, y_train)
print("  RF tayyor")

# SVM
svm = SVC(
    kernel='rbf',
    C=1.0,
    gamma='scale',
    probability=True,
    class_weight='balanced',
    random_state=SEED,
)
svm.fit(X_train_s, y_train)
print("  SVM tayyor")

# Neural Network
nn = MLPClassifier(
    hidden_layer_sizes=(128, 64, 32),
    activation='relu',
    solver='adam',
    alpha=0.001,
    batch_size=64,
    learning_rate_init=0.001,
    max_iter=300,
    random_state=SEED,
    early_stopping=True,
    validation_fraction=0.1,
)
nn.fit(X_train_s, y_train)
print("  NN tayyor")


# ── 6. Baholash ───────────────────────────────────────────────────────────────
def evaluate(model, X_t, y_t, name):
    y_pred = model.predict(X_t)
    y_prob = model.predict_proba(X_t)[:, 1]
    return {
        'model': name,
        'accuracy': round(accuracy_score(y_t, y_pred), 4),
        'precision': round(precision_score(y_t, y_pred, zero_division=0), 4),
        'recall': round(recall_score(y_t, y_pred, zero_division=0), 4),
        'f1': round(f1_score(y_t, y_pred, zero_division=0), 4),
        'roc_auc': round(roc_auc_score(y_t, y_prob), 4),
        'y_pred': y_pred,
        'y_prob': y_prob,
    }


print("\n5. Baholash natijalari:")
results = {}
for model, name in [(rf, 'Random Forest'), (svm, 'SVM'), (nn, 'Neural Network')]:
    r = evaluate(model, X_test_s, y_test, name)
    results[name] = r
    print(f"\n  [{name}]")
    print(f"    Accuracy:  {r['accuracy']:.4f}")
    print(f"    Precision: {r['precision']:.4f}")
    print(f"    Recall:    {r['recall']:.4f}")
    print(f"    F1:        {r['f1']:.4f}")
    print(f"    ROC-AUC:   {r['roc_auc']:.4f}")

# Ensemble (o'rtacha ehtimollik)
rf_prob = rf.predict_proba(X_test_s)[:, 1]
svm_prob = svm.predict_proba(X_test_s)[:, 1]
nn_prob = nn.predict_proba(X_test_s)[:, 1]
ensemble_prob = (rf_prob + svm_prob + nn_prob) / 3
ensemble_pred = (ensemble_prob >= 0.5).astype(int)
results['Ensemble'] = {
    'model': 'Ensemble',
    'accuracy': round(accuracy_score(y_test, ensemble_pred), 4),
    'precision': round(precision_score(y_test, ensemble_pred, zero_division=0), 4),
    'recall': round(recall_score(y_test, ensemble_pred, zero_division=0), 4),
    'f1': round(f1_score(y_test, ensemble_pred, zero_division=0), 4),
    'roc_auc': round(roc_auc_score(y_test, ensemble_prob), 4),
    'y_pred': ensemble_pred,
    'y_prob': ensemble_prob,
}
r = results['Ensemble']
print(f"\n  [Ensemble]")
print(f"    Accuracy:  {r['accuracy']:.4f}")
print(f"    F1:        {r['f1']:.4f}")
print(f"    ROC-AUC:   {r['roc_auc']:.4f}")

# ── 7. Taqqoslash jadvali ─────────────────────────────────────────────────────
metrics_df = pd.DataFrame([
    {k: v for k, v in r.items() if k not in ('y_pred', 'y_prob')}
    for r in results.values()
]).set_index('model')
print("\n6. Taqqoslash jadvali:")
print(metrics_df.to_string())

# ── 8. Grafiklar ──────────────────────────────────────────────────────────────
print("\n7. Grafiklar saqlanyapti...")

# ROC qiyshiqlik chiziqlar
plt.figure(figsize=(8, 6))
colors = ['#2563EB', '#10B981', '#F59E0B', '#EF4444']
for (name, r), color in zip(results.items(), colors):
    fpr, tpr, _ = roc_curve(y_test, r['y_prob'])
    plt.plot(fpr, tpr, color=color, lw=2,
             label=f"{name} (AUC={r['roc_auc']:.3f})")
plt.plot([0, 1], [0, 1], 'k--', lw=1)
plt.xlabel("False Positive Rate")
plt.ylabel("True Positive Rate")
plt.title("ROC egri chiziqlari")
plt.legend(loc='lower right')
plt.grid(alpha=0.3)
plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'roc_curves.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/roc_curves.png")

# Metrikalar taqqoslash
fig, ax = plt.subplots(figsize=(10, 5))
metric_names = ['accuracy', 'precision', 'recall', 'f1', 'roc_auc']
x = np.arange(len(metric_names))
width = 0.2
for i, (name, r) in enumerate(results.items()):
    vals = [r[m] for m in metric_names]
    ax.bar(x + i * width, vals, width, label=name,
           color=['#2563EB', '#10B981', '#F59E0B', '#EF4444'][i], alpha=0.85)
ax.set_xticks(x + width * 1.5)
ax.set_xticklabels(metric_names)
ax.set_ylim(0, 1.05)
ax.set_ylabel("Qiymat")
ax.set_title("Modellar metrikalari taqqoslash")
ax.legend()
ax.grid(axis='y', alpha=0.3)
plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'metrics_comparison.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/metrics_comparison.png")

# Confusion matrix (RF)
fig, axes = plt.subplots(1, 3, figsize=(15, 4))
for ax, (name, model) in zip(axes, [
    ('Random Forest', rf), ('SVM', svm), ('Neural Network', nn)
]):
    ConfusionMatrixDisplay.from_predictions(
        y_test, model.predict(X_test_s),
        display_labels=['Yaxshi', 'Default'],
        colorbar=False, ax=ax,
        cmap='Blues',
    )
    ax.set_title(name)
plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'confusion_matrices.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/confusion_matrices.png")

# Feature importance (RF)
fi = rf.feature_importances_
fi_df = pd.DataFrame({'feature': FEATURE_COLS, 'importance': fi})
fi_df = fi_df.sort_values('importance', ascending=True).tail(15)

plt.figure(figsize=(9, 7))
plt.barh(fi_df['feature'], fi_df['importance'], color='#2563EB')
plt.xlabel("Feature importance")
plt.title("Random Forest — Feature Importance (top 15)")
plt.tight_layout()
plt.savefig(os.path.join(PLOTS_DIR, 'feature_importance.png'), dpi=150, bbox_inches='tight')
plt.close()
print(f"  -> {PLOTS_DIR}/feature_importance.png")

# ── 9. JSON eksport ───────────────────────────────────────────────────────────
print("\n8. JSON eksport...")

# scaler.json
scaler_data = {
    'feature_names': FEATURE_COLS,
    'mean': scaler.mean_.tolist(),
    'scale': scaler.scale_.tolist(),
    'n_features': len(FEATURE_COLS),
}
with open(os.path.join(EXPORT_DIR, 'scaler.json'), 'w') as f:
    json.dump(scaler_data, f, indent=2)
print(f"  -> scaler.json")

# rf_model.json
def export_tree(tree, feature_names):
    t = tree.tree_
    nodes = []
    for i in range(t.node_count):
        if t.children_left[i] == -1:
            # Barg: sinf ehtimolliklarini hisoblash
            values = t.value[i][0]
            total = values.sum()
            probs = (values / total).tolist() if total > 0 else [0.5, 0.5]
            nodes.append({
                'feature_index': -1,
                'threshold': -1.0,
                'left': -1,
                'right': -1,
                'class_probabilities': probs,
            })
        else:
            nodes.append({
                'feature_index': int(t.feature[i]),
                'threshold': float(t.threshold[i]),
                'left': int(t.children_left[i]),
                'right': int(t.children_right[i]),
                'class_probabilities': None,
            })
    return nodes


rf_data = {
    'model_type': 'random_forest',
    'n_estimators': len(rf.estimators_),
    'n_features': len(FEATURE_COLS),
    'n_classes': 2,
    'feature_importances': rf.feature_importances_.tolist(),
    'feature_names': FEATURE_COLS,
    'trees': [export_tree(est, FEATURE_COLS) for est in rf.estimators_],
    'metrics': {
        'accuracy': results['Random Forest']['accuracy'],
        'precision': results['Random Forest']['precision'],
        'recall': results['Random Forest']['recall'],
        'f1': results['Random Forest']['f1'],
        'roc_auc': results['Random Forest']['roc_auc'],
    },
}
with open(os.path.join(EXPORT_DIR, 'rf_model.json'), 'w') as f:
    json.dump(rf_data, f)
size_kb = os.path.getsize(os.path.join(EXPORT_DIR, 'rf_model.json')) / 1024
print(f"  -> rf_model.json ({size_kb:.0f} KB)")

# svm_model.json
svm_data = {
    'model_type': 'svm_rbf',
    'n_features': len(FEATURE_COLS),
    'n_support_vectors': int(svm.n_support_.sum()),
    'gamma': float(svm._gamma),
    'intercept': svm.intercept_.tolist(),
    'dual_coef': svm.dual_coef_.tolist(),
    'support_vectors': svm.support_vectors_.tolist(),
    'feature_names': FEATURE_COLS,
    'metrics': {
        'accuracy': results['SVM']['accuracy'],
        'precision': results['SVM']['precision'],
        'recall': results['SVM']['recall'],
        'f1': results['SVM']['f1'],
        'roc_auc': results['SVM']['roc_auc'],
    },
}
with open(os.path.join(EXPORT_DIR, 'svm_model.json'), 'w') as f:
    json.dump(svm_data, f)
size_kb = os.path.getsize(os.path.join(EXPORT_DIR, 'svm_model.json')) / 1024
print(f"  -> svm_model.json ({size_kb:.0f} KB)")

# nn_model.json
nn_layers = []
for i, (w, b) in enumerate(zip(nn.coefs_, nn.intercepts_)):
    activation = nn.activation if i < len(nn.coefs_) - 1 else nn.out_activation_
    nn_layers.append({
        'layer_index': i,
        'weights': w.tolist(),
        'biases': b.tolist(),
        'activation': activation,
        'in_features': w.shape[0],
        'out_features': w.shape[1],
    })

nn_data = {
    'model_type': 'mlp',
    'n_features': len(FEATURE_COLS),
    'n_classes': 2,
    'hidden_layer_sizes': list(nn.hidden_layer_sizes),
    'n_layers': len(nn_layers),
    'layers': nn_layers,
    'feature_names': FEATURE_COLS,
    'metrics': {
        'accuracy': results['Neural Network']['accuracy'],
        'precision': results['Neural Network']['precision'],
        'recall': results['Neural Network']['recall'],
        'f1': results['Neural Network']['f1'],
        'roc_auc': results['Neural Network']['roc_auc'],
    },
}
with open(os.path.join(EXPORT_DIR, 'nn_model.json'), 'w') as f:
    json.dump(nn_data, f)
size_kb = os.path.getsize(os.path.join(EXPORT_DIR, 'nn_model.json')) / 1024
print(f"  -> nn_model.json ({size_kb:.0f} KB)")

# model_metadata.json (Dart seed uchun)
metadata = {
    'models': [
        {
            'model_type': 'rf',
            'version': '1.0.0',
            'n_features': len(FEATURE_COLS),
            **{k: v for k, v in results['Random Forest'].items()
               if k in ('accuracy', 'precision', 'recall', 'f1', 'roc_auc')},
        },
        {
            'model_type': 'svm',
            'version': '1.0.0',
            'n_features': len(FEATURE_COLS),
            **{k: v for k, v in results['SVM'].items()
               if k in ('accuracy', 'precision', 'recall', 'f1', 'roc_auc')},
        },
        {
            'model_type': 'nn',
            'version': '1.0.0',
            'n_features': len(FEATURE_COLS),
            **{k: v for k, v in results['Neural Network'].items()
               if k in ('accuracy', 'precision', 'recall', 'f1', 'roc_auc')},
        },
    ],
    'feature_names': FEATURE_COLS,
    'feature_importances': dict(zip(FEATURE_COLS, rf.feature_importances_.tolist())),
}
with open(os.path.join(EXPORT_DIR, 'model_metadata.json'), 'w') as f:
    json.dump(metadata, f, indent=2)
print(f"  -> model_metadata.json")

print("\n" + "=" * 60)
print("BARCHA BOSQICHLAR MUVAFFAQIYATLI TUGADI!")
print(f"Grafiklar: {PLOTS_DIR}/")
print(f"Modellar:  {EXPORT_DIR}/")
print("=" * 60)
