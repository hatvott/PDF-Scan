// lib/features/earn/earn_points_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';

class EarnPointsScreen extends ConsumerWidget {
  const EarnPointsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pointsProvider);
    final rc = ref.watch(remoteConfigProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FA),
        elevation: 0,
        title: const Text('Nạp điểm', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.pop()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          // Balance card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF14B8A6), Color(0xFF0F766E)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              const Text('Số điểm hiện tại', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 8),
              Text('$points', style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w800)),
              const Text('điểm', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 32),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Cách kiếm điểm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 16),
          // Short ad card
          _EarnOptionCard(
            icon: '📺',
            title: 'Xem quảng cáo ngắn (~30 giây)',
            subtitle: '+${rc.shortAdReward} điểm mỗi lần',
            buttonLabel: 'Xem ngay',
            onTap: () async {
              final ads = ref.read(adsServiceProvider);
              final pts = ref.read(pointsProvider.notifier);
              await ads.showRewardedAd(onEarned: (p) => pts.addPoints(p));
            },
          ),
          const SizedBox(height: 12),
          // Video clip card
          _EarnOptionCard(
            icon: '🎬',
            title: 'Xem video clip (~60 giây)',
            subtitle: '+${rc.clipAdReward} điểm mỗi lần',
            buttonLabel: 'Xem clip',
            onTap: () async {
              final ads = ref.read(adsServiceProvider);
              final pts = ref.read(pointsProvider.notifier);
              await ads.showClipAd(onEarned: (p) => pts.addPoints(p));
            },
          ),
          const Spacer(),
          // Pro upsell
          GestureDetector(
            onTap: () => context.push('/pro'),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F3FF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF7C3AED).withValues(alpha: 0.3)),
              ),
              child: const Row(children: [
                Text('⚡', style: TextStyle(fontSize: 20)),
                SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Nâng cấp Pro', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
                  Text('Điểm vô hạn + bỏ quảng cáo', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                ])),
                Icon(Icons.chevron_right, color: Color(0xFF7C3AED)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _EarnOptionCard extends StatelessWidget {
  final String icon, title, subtitle, buttonLabel;
  final VoidCallback onTap;
  const _EarnOptionCard({required this.icon, required this.title, required this.subtitle,
    required this.buttonLabel, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Text(icon, style: const TextStyle(fontSize: 32)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        Text(subtitle, style: const TextStyle(color: Color(0xFF14B8A6), fontSize: 13, fontWeight: FontWeight.w700)),
      ])),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14B8A6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
        onPressed: onTap,
        child: Text(buttonLabel, style: const TextStyle(fontSize: 12)),
      ),
    ]),
  );
}
