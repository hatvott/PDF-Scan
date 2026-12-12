// lib/features/scan/ai_clean_screen.dart
import 'dart:io';
import '../../core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

class AiCleanScreen extends ConsumerStatefulWidget {
  const AiCleanScreen({super.key, required this.imagePaths});
  final List<String> imagePaths;
  @override ConsumerState<AiCleanScreen> createState() => _AiCleanScreenState();
}

class _AiCleanScreenState extends ConsumerState<AiCleanScreen> {
  bool _showBefore = true; // toggle for before/after slider
  bool _processing = false;
  List<String> _processedPaths = [];

  @override
  void initState() {
    super.initState();
    _processedPaths = List.from(widget.imagePaths);
    _runEnhancement();
  }

  Future<void> _runEnhancement() async {
    setState(() => _processing = true);
    final enhance = ref.read(enhanceServiceProvider);
    final results = <String>[];
    for (final path in widget.imagePaths) {
      final bytes = await File(path).readAsBytes();
      final enhanced = await enhance.apply(bytes, EnhanceFilter.auto);
      final out = path.replaceAll('.jpg', '_clean.jpg');
      await File(out).writeAsBytes(enhanced);
      results.add(out);
    }
    if (mounted) setState(() { _processedPaths = results; _processing = false; });
  }

  @override
  Widget build(BuildContext context) {
    final rc = ref.watch(remoteConfigProvider);
    if (!rc.enableAiClean) {
      // Feature flag off — skip to review
      WidgetsBinding.instance.addPostFrameCallback((_) =>
        context.push(Routes.review, extra: widget.imagePaths));
      return const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black, foregroundColor: Colors.white,
        title: const Text('AI Làm sạch', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: _processing ? null : () =>
              context.push(Routes.review, extra: _processedPaths),
            child: const Text('Dùng', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: _processing
        ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            CircularProgressIndicator(color: AppColors.primary),
            SizedBox(height: 16),
            Text('Đang xử lý...', style: TextStyle(color: Colors.white)),
          ]))
        : Column(children: [
          Expanded(child: GestureDetector(
            onTapDown: (_) => setState(() => _showBefore = true),
            onTapUp: (_) => setState(() => _showBefore = false),
            child: Stack(children: [
              Image.file(File(_processedPaths.first), fit: BoxFit.contain, width: double.infinity),
              if (_showBefore)
                Image.file(File(widget.imagePaths.first), fit: BoxFit.contain, width: double.infinity),
              Positioned(bottom: 16, left: 0, right: 0,
                child: Center(child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    _showBefore ? 'Trước' : 'Sau',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ))),
            ]),
          )),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Giữ để xem ảnh gốc · Thả để xem kết quả',
              style: TextStyle(color: Colors.white54, fontSize: 12)),
          ),
        ]),
    );
  }
}
