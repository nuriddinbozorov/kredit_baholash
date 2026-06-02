"""
Sintetik kredit ma'lumotlar to'plamini generatsiya qilish.
German Credit Data tuzilishiga o'xshash, lekin O'zbekiston kontekstida.
1000 ta yozuv, 20+ feature.
"""

import numpy as np
import pandas as pd

SEED = 42
N = 1500
rng = np.random.default_rng(SEED)

# ─── Kategorik kodlar ───────────────────────────────────────────────────────
EMP_STATUS = {
    0: 'unemployed',
    1: 'less_1_year',
    2: '1_to_4_years',
    3: '4_to_7_years',
    4: 'more_7_years',
}
EDU_LEVEL = {
    0: 'secondary',
    1: 'vocational',
    2: 'bachelor',
    3: 'master',
    4: 'phd',
}
PURPOSE = {
    0: 'car',
    1: 'furniture',
    2: 'radio_tv',
    3: 'domestic_appliances',
    4: 'repairs',
    5: 'education',
    6: 'vacation',
    7: 'retraining',
    8: 'business',
    9: 'other',
}
GENDER = {0: 'male', 1: 'female'}
MARITAL = {0: 'single', 1: 'married', 2: 'divorced', 3: 'widowed'}


def generate_dataset(n: int = N) -> pd.DataFrame:
    # ── Asosiy demografik ────────────────────────────────────────────────────
    age = rng.integers(18, 70, n)
    gender_code = rng.integers(0, 2, n)
    marital_code = rng.integers(0, 4, n)
    dependents = rng.integers(0, 5, n)
    edu_code = rng.integers(0, 5, n)
    emp_code = rng.integers(0, 5, n)

    # Ta'lim darajasiga qarab ish tajribasi
    emp_years = np.where(
        emp_code == 0, 0,
        np.where(emp_code == 1, rng.uniform(0, 1, n),
                 np.where(emp_code == 2, rng.uniform(1, 4, n),
                          np.where(emp_code == 3, rng.uniform(4, 7, n),
                                   rng.uniform(7, 40, n))))
    ).clip(0, 40)

    # ── Moliyaviy ma'lumotlar ─────────────────────────────────────────────────
    # Daromad: ta'lim va tajribaga bog'liq
    base_income = (edu_code * 800_000 + emp_code * 600_000
                   + rng.normal(2_000_000, 800_000, n))
    monthly_income = np.maximum(500_000, base_income)

    # Xarajatlar: daromadning 30–70%
    expense_ratio = rng.uniform(0.30, 0.70, n)
    monthly_expenses = monthly_income * expense_ratio

    # Mavjud qarz
    has_debt = rng.random(n) < 0.6
    existing_debt = np.where(
        has_debt,
        monthly_income * rng.uniform(0.5, 6.0, n),
        0.0,
    )

    # Jamg'arma
    savings = np.maximum(0, monthly_income * rng.uniform(-1, 12, n))

    # Mulk
    has_property = rng.random(n) < 0.45
    has_car = rng.random(n) < 0.40
    assets_value = (
        has_property.astype(float) * rng.uniform(50_000_000, 500_000_000, n)
        + has_car.astype(float) * rng.uniform(10_000_000, 80_000_000, n)
    )

    debt_to_income = existing_debt / np.maximum(monthly_income, 1)

    # ── Kredit tarixi ─────────────────────────────────────────────────────────
    prev_loans = rng.integers(0, 10, n)
    defaults = np.minimum(
        prev_loans,
        rng.integers(0, 4, n) * (rng.random(n) < 0.25).astype(int),
    )
    late_payments = np.minimum(
        prev_loans * 2,
        rng.integers(0, 8, n) * (rng.random(n) < 0.40).astype(int),
    )
    max_delay_days = np.where(
        late_payments > 0,
        rng.integers(1, 180, n),
        0,
    )
    credit_score = np.clip(
        650
        - defaults * 50
        - late_payments * 10
        - (max_delay_days / 10).astype(int)
        + (prev_loans - defaults) * 5
        + rng.integers(-30, 30, n),
        300, 850,
    )
    total_credit_used = prev_loans * monthly_income * rng.uniform(0.5, 3, n)
    oldest_account_years = np.minimum(
        rng.uniform(0, 20, n),
        age.astype(float) - 18,
    ).clip(0)

    # ── Kredit parametrlari ───────────────────────────────────────────────────
    purpose_code = rng.integers(0, 10, n)
    loan_amount = monthly_income * rng.uniform(2, 24, n)
    term_months = rng.choice([6, 12, 18, 24, 36, 48, 60, 72, 84], n)
    loan_to_income = loan_amount / np.maximum(monthly_income, 1)

    # ── TARGET: risk labeli ───────────────────────────────────────────────────
    # Xavf ballari (ko'proq = yuqori xavf)
    risk_score = (
        (debt_to_income * 0.25)
        + ((defaults / np.maximum(prev_loans, 1)) * 0.20)
        + ((late_payments / np.maximum(prev_loans * 2 + 1, 1)) * 0.15)
        + ((max_delay_days / 180) * 0.10)
        + ((loan_to_income / 24) * 0.10)
        + ((1 - credit_score / 850) * 0.15)
        + ((np.maximum(monthly_expenses - monthly_income * 0.5, 0)
             / monthly_income) * 0.05)
        + rng.uniform(-0.05, 0.05, n)
    )

    default_label = (risk_score > 0.40).astype(int)

    # ── DataFrame ─────────────────────────────────────────────────────────────
    df = pd.DataFrame({
        'age': age,
        'gender': [GENDER[g] for g in gender_code],
        'gender_encoded': gender_code,
        'marital_status': [MARITAL[m] for m in marital_code],
        'marital_encoded': marital_code,
        'dependents_count': dependents,
        'education_level': [EDU_LEVEL[e] for e in edu_code],
        'education_encoded': edu_code,
        'employment_status': [EMP_STATUS[e] for e in emp_code],
        'employment_status_encoded': emp_code,
        'employment_years': emp_years.round(1),
        'monthly_income': monthly_income.round(0),
        'monthly_expenses': monthly_expenses.round(0),
        'existing_debt': existing_debt.round(0),
        'savings': savings.round(0),
        'assets_value': assets_value.round(0),
        'has_property': has_property.astype(int),
        'has_car': has_car.astype(int),
        'debt_to_income_ratio': debt_to_income.round(4),
        'previous_loans_count': prev_loans,
        'defaults_count': defaults,
        'late_payments_count': late_payments,
        'max_delay_days': max_delay_days,
        'current_credit_score': credit_score,
        'total_credit_used': total_credit_used.round(0),
        'oldest_account_years': oldest_account_years.round(1),
        'loan_amount': loan_amount.round(0),
        'term_months': term_months,
        'purpose': [PURPOSE[p] for p in purpose_code],
        'purpose_encoded': purpose_code,
        'loan_to_income': loan_to_income.round(4),
        'default': default_label,
    })

    return df


if __name__ == '__main__':
    df = generate_dataset()
    out_path = 'ml_training/data/credit_data.csv'
    df.to_csv(out_path, index=False)
    print(f"Dataset saqlandi: {out_path}")
    print(f"Shakl: {df.shape}")
    print(f"Default nisbati: {df['default'].mean():.2%}")
    print(df.describe().T[['mean', 'std', 'min', 'max']].to_string())
