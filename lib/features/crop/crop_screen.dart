// lib/features/crop/crop_screen.dart
import 'dart:io';
import '../../core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../core/tips/feature_tip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/router/app_router.dart';
import 'crop_editor.dart';
import 'crop_provider.dart';

class CropScreen extends ConsumerStatefulWidget {
  const CropScreen({super.key, required this.imagePaths});
  final List<String> imagePaths;
  @override ConsumerState<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends ConsumerState<CropScreen> {
  late CropEditorController _editorCtrl;
  double _rotation = 0;
  Size _imageSize = Size.zero;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cropSessionProvider.notifier).init(widget.imagePaths);
      AppTips.crop(context);
      _loadImageSize(widget.imagePaths.first);
    });
  }

  void _loadImageSize(String path) {
    final image = Image.file(File(path));
    image.image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener((info, _) {
        if (!mounted) return;
        final size = Size(
          info.image.width.toDouble(), info.image.height.toDouble());
        setState(() {
          _imageSize = size;
          _editorCtrl = CropEditorController(imageSize: size);
        });
      }),
    );
  }

  Future<void> _confirm() async {
    if (_imageSize == Size.zero) return;
    await ref.read(cropSessionProvider.notifier).applyCrop(
      index: _currentIndex,
      corners: _editorCtrl.corners,
      rotation: _rotation,
      imageSize: _imageSize,
    );
    if (!mounted) return;

    final total = widget.imagePaths.length;
    if (_currentIndex < total - 1) {
      // Advance to next page: reset editor state and load the next image.
      setState(() {
        _currentIndex += 1;
        _rotation = 0;
        _imageSize = Size.zero;
      });
      ref.read(cropSessionProvider.notifier).setRotation(0);
      _loadImageSize(widget.imagePaths[_currentIndex]);
    } else {
      // All pages have been cropped — navigate to enhance.
      final paths = ref.read(cropSessionProvider).imagePaths;
      context.push(Routes.enhance, extra: paths);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(cropSessionProvider);
    final total = widget.imagePaths.length;
    final isLastPage = _currentIndex >= total - 1;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          total > 1 ? l10n.cropImagePage(_currentIndex + 1, total) : l10n.cropImage,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: session.isProcessing ? null : _confirm,
            child: Text(
              isLastPage ? l10n.done : l10n.next,
              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: _imageSize == Size.zero
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(builder: (_, constraints) {
              final displaySize = Size(constraints.maxWidth, constraints.maxHeight);
              return Stack(children: [
                Image.file(File(widget.imagePaths[_currentIndex]),
                  width: displaySize.width, height: displaySize.height, fit: BoxFit.contain),
                CropEditorOverlay(
                  controller: _editorCtrl,
                  displaySize: displaySize,
                  rotation: _rotation,
                ),
              ]);
            }),
        ),
        // Rotation slider
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Row(children: [
            const Icon(Icons.rotate_left, color: Colors.white54),
            Expanded(
              child: Slider(
                value: _rotation,
                min: -45, max: 45,
                activeColor: AppColors.primary,
                onChanged: (v) {
                  setState(() => _rotation = v);
                  ref.read(cropSessionProvider.notifier).setRotation(v);
                },
              ),
            ),
            const Icon(Icons.rotate_right, color: Colors.white54),
          ]),
        ),
        if (session.isProcessing)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
      ]),
    );
  }
}
