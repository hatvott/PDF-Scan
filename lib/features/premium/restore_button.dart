import 'package:flutter/material.dart';
import '../../core/iap/purchase_service.dart';

class RestoreButton extends StatefulWidget {
  final VoidCallback? onRestored;
  const RestoreButton({super.key, this.onRestored});

  @override
  State<RestoreButton> createState() => _RestoreButtonState();
}

class _RestoreButtonState extends State<RestoreButton> {
  bool _loading = false;

  Future<void> _restore() async {
    setState(() => _loading = true);
    try {
      final ok = await PurchaseService.restorePurchases();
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
