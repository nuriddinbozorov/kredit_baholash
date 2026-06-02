class AppValidators {
  AppValidators._();

  static String? required(String? value, {String fieldName = 'Maydon'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName kiritilishi shart';
    }
    return null;
  }

  static String? positiveNumber(String? value, {String fieldName = 'Qiymat'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName kiritilishi shart';
    }
    final n = double.tryParse(value.replaceAll(' ', '').replaceAll(',', '.'));
    if (n == null || n <= 0) {
      return '$fieldName musbat son bo\'lishi kerak';
    }
    return null;
  }

  static String? nonNegativeInt(String? value, {String fieldName = 'Qiymat'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName kiritilishi shart';
    }
    final n = int.tryParse(value.trim());
    if (n == null || n < 0) {
      return '$fieldName 0 yoki undan katta son bo\'lishi kerak';
    }
    return null;
  }

  /// Telefon — MAJBURIY (DB'da min 9 belgi cheklovi bor).
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Telefon raqami kiritilishi shart';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 9) {
      return 'Telefon raqami kamida 9 ta raqamdan iborat bo\'lishi kerak';
    }
    return null;
  }

  static String? pin(String? value) {
    if (value == null || value.length < 4) {
      return 'PIN kamida 4 ta raqamdan iborat bo\'lishi kerak';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'PIN faqat raqamlardan iborat bo\'lishi kerak';
    }
    return null;
  }

  static String? creditScore(String? value) {
    final n = int.tryParse(value?.trim() ?? '');
    if (n == null || n < 300 || n > 850) {
      return 'Kredit reyting 300–850 orasida bo\'lishi kerak';
    }
    return null;
  }
}
