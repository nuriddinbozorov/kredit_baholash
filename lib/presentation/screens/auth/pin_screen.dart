import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../providers/auth_provider.dart';

class PinScreen extends ConsumerStatefulWidget {
  final bool isSetup;

  const PinScreen({super.key, this.isSetup = false});

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  final List<String> _entered = [];
  List<String>? _firstPin;
  bool _error = false;
  bool _loading = false;
  static const int _pinLength = 4;

  String _title(BuildContext context) {
    if (widget.isSetup) {
      return _firstPin == null
          ? context.l10n.setupPin
          : context.l10n.confirmPin;
    }
    return context.l10n.enterPin;
  }

  String _subtitle(BuildContext context) {
    if (widget.isSetup) {
      return _firstPin == null
          ? '4 ta raqamli PIN kod kiriting'
          : 'Tasdiqlash uchun PIN ni qayta kiriting';
    }
    return _error ? context.l10n.pinWrong : 'Tizimga kirish uchun';
  }

  void _onKeyTap(String digit) {
    if (_loading || _entered.length >= _pinLength) return;
    setState(() {
      _entered.add(digit);
      _error = false;
    });
    if (_entered.length == _pinLength) {
      _handleComplete();
    }
  }

  void _onDelete() {
    if (_entered.isNotEmpty && !_loading) {
      setState(() {
        _entered.removeLast();
        _error = false;
      });
    }
  }

  Future<void> _handleComplete() async {
    final pin = _entered.join();
    setState(() => _loading = true);

    if (widget.isSetup) {
      if (_firstPin == null) {
        setState(() {
          _firstPin = List.from(_entered);
          _entered.clear();
          _loading = false;
        });
        return;
      }
      // Tasdiqlash
      if (pin == _firstPin!.join()) {
        await ref.read(authProvider.notifier).setPin(pin);
        if (mounted) context.go('/dashboard');
      } else {
        setState(() {
          _error = true;
          _entered.clear();
          _firstPin = null;
          _loading = false;
        });
      }
      return;
    }

    // Oddiy kirish
    final ok = await ref.read(authProvider.notifier).verifyPin(pin);
    if (!mounted) return;
    if (ok) {
      context.go('/dashboard');
    } else {
      setState(() {
        _error = true;
        _entered.clear();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.account_balance,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Kredit Baholash',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                _title(context),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _subtitle(context),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: _error ? AppColors.error : AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pinLength, (i) {
                  final filled = i < _entered.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _error
                          ? AppColors.error
                          : filled
                              ? AppColors.primary
                              : AppColors.border,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 48),
              _buildKeypad(),
              const SizedBox(height: 32),
                  if (!widget.isSetup)
                    TextButton(
                      onPressed: () {},
                      child: const Text('PIN esdan chiqdimi?'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    return Column(
      children: [
        for (final row in [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
          ['', '0', 'del'],
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((k) {
                if (k.isEmpty) return const SizedBox(width: 72, height: 72);
                if (k == 'del') {
                  return _KeypadButton(
                    onTap: _onDelete,
                    child: const Icon(Icons.backspace_outlined, size: 22),
                  );
                }
                return _KeypadButton(
                  onTap: () => _onKeyTap(k),
                  child: Text(
                    k,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _KeypadButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(36),
        child: InkWell(
          borderRadius: BorderRadius.circular(36),
          onTap: onTap,
          child: SizedBox(
            width: 72,
            height: 72,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
