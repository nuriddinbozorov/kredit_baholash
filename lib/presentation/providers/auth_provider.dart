import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

enum AuthStatus { unknown, authenticated, unauthenticated, pinNotSet }

class AuthNotifier extends AsyncNotifier<AuthStatus> {
  @override
  Future<AuthStatus> build() async {
    final prefs = await SharedPreferences.getInstance();
    final hasPin = prefs.containsKey(AppConstants.keyPinHash);
    if (!hasPin) return AuthStatus.pinNotSet;
    return AuthStatus.unauthenticated;
  }

  Future<bool> verifyPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(AppConstants.keyPinHash);
    if (stored == null) return false;
    final hash = _hashPin(pin);
    if (hash == stored) {
      state = const AsyncData(AuthStatus.authenticated);
      return true;
    }
    return false;
  }

  Future<void> setPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keyPinHash, _hashPin(pin));
    state = const AsyncData(AuthStatus.authenticated);
  }

  Future<void> logout() async {
    state = const AsyncData(AuthStatus.unauthenticated);
  }

  String _hashPin(String pin) {
    final bytes = utf8.encode(pin);
    return sha256.convert(bytes).toString();
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthStatus>(
  AuthNotifier.new,
);
