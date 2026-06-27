// lib/features/premium/pro_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';

class ProScreen extends ConsumerStatefulWidget {
  const ProScreen({super.key});

  @override
  ConsumerState<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends ConsumerState<ProScreen> {
  bool _loading = false;

  Future<void> _onUpgrade() async {
    if (_loading) return;
    setState(() => _loading = true);
    final purchase = ref.read(purchaseServiceProvider);
    final ok = await purchase.purchasePro();
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok
          ? 'Nâng cấp Pro thành công!'
          : 'Mua hàng không thành công. Vui lòng thử lại.'),
    ));
  }

  Future<void> _onRestore() async {
    if (_loading) return;
    setState(() => _loading = true);
    final purchase = ref.read(purchaseServiceProvider);
    final ok = await purchase.restorePro();
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok
          ? 'Khôi phục giao dịch thành công!'
          : 'Không tìm thấy giao dịch để khôi phục.'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isPro = ref.watch(isProProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const Text('⚡', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text('Nâng cấp Pro',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF7C3AED))),
          const SizedBox(height: 8),
          const Text('Mua một lần, dùng mãi mãi.',
            style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)), textAlign: TextAlign.center),
          const SizedBox(height: 32),
          const _FeatureRow(icon: '🚫', text: 'Xóa toàn bộ quảng cáo'),
          const _FeatureRow(icon: '∞', text: 'Điểm vô hạn — scan không giới hạn'),
          const _FeatureRow(icon: '⚡', text: 'Tất cả tính năng hiện tại và tương lai'),
          const Spacer(),
          if (isPro)
            Container(
              width: double.infinity, padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFF5F3FF), borderRadius: BorderRadius.circular(12)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.verified, color: Color(0xFF7C3AED)),
                SizedBox(width: 8),
                Text('Bạn đang dùng Pro!', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
              ]),
            )
          else ...[
            SizedBox(
              width: double.infinity, height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                ),
                onPressed: _loading ? null : _onUpgrade,
                child: _loading
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Nâng cấp Pro — \$2.99', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _loading ? null : _onRestore,
              child: const Text('Khôi phục giao dịch', style: TextStyle(color: Color(0xFF6B7280))),
            ),
          ],
          const SizedBox(height: 8),
          const Text('Không có trial ẩn. Không tự động gia hạn.',
            style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String icon, text;
  const _FeatureRow({required this.icon, required this.text});
  @override Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(children: [
      Text(icon, style: const TextStyle(fontSize: 20)),
      const SizedBox(width: 16),
      Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
    ]),
  );
}
