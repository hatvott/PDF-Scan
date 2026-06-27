import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/core_providers.dart';

class RestoreButton extends ConsumerStatefulWidget {
  final VoidCallback? onRestored;
  const RestoreButton({super.key, this.onRestored});

  @override
  ConsumerState<RestoreButton> createState() => _RestoreButtonState();
}

class _RestoreButtonState extends ConsumerState<RestoreButton> {
  bool _loading = false;

  Future<void> _restore() async {
    setState(() => _loading = true);
    try {
      final ok = await ref.read(purchaseServiceProvider).restorePro();
      if (!mounted) return;
      if (ok) {
        widget.onRestored?.call();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No previous purchase found.')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: _loading ? null : _restore,
        child: const Text('Restore Purchase'),
      ),
    );
  }
}
