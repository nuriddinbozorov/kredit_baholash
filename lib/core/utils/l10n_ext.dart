import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  // ignore: unnecessary_non_null_assertion
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
