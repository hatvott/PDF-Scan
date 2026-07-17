// lib/features/crop/crop_provider.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:image/image.dart' as img;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path_provider/path_provider.dart';

part 'crop_provider.g.dart';

// ---------------------------------------------------------------------------
// Isolate helpers — must be top-level for compute()
// ---------------------------------------------------------------------------

class _CropArgs {
  final String inputPath;
  final String outputPath;
  final List<double> cornersFlat; // [TL.dx, TL.dy, TR.dx, TR.dy, BR.dx, BR.dy, BL.dx, BL.dy]
  final double rotation;
  const _CropArgs({
    required this.inputPath,
    required this.outputPath,
    required this.cornersFlat,
    required this.rotation,
  });
}

// Runs in a background isolate — no setState/Riverpod access here.
String _cropInIsolate(_CropArgs args) {
  final inputBytes = File(args.inputPath).readAsBytesSync();
  img.Image? image = img.decodeImage(inputBytes);
  if (image == null) return args.inputPath;

  // copyRectify uses 0-based pixel indices: valid range is 0..(dim-1).
  // The default corners sit at (width, height) which is 1 pixel out of range,
  // causing a RangeError inside copyRectify. Clamp all coords to stay inside.
  final maxX = (image.width - 1).toDouble();
  final maxY = (image.height - 1).toDouble();
  double cx(double v) => v.clamp(0.0, maxX);
  double cy(double v) => v.clamp(0.0, maxY);

  final c = args.cornersFlat;
  image = img.copyRectify(
    image,
    topLeft:     img.Point(cx(c[0]).toInt(), cy(c[1]).toInt()),
    topRight:    img.Point(cx(c[2]).toInt(), cy(c[3]).toInt()),
    bottomRight: img.Point(cx(c[4]).toInt(), cy(c[5]).toInt()),
    bottomLeft:  img.Point(cx(c[6]).toInt(), cy(c[7]).toInt()),
  );

  if (args.rotation != 0) {
    image = img.copyRotate(image, angle: args.rotation);
  }

  File(args.outputPath).writeAsBytesSync(img.encodeJpg(image, quality: 92));
  return args.outputPath;
}

class CropSessionState {
  final List<String> imagePaths;
  final int currentIndex;
  final double rotation; // degrees
  final bool isProcessing;

  const CropSessionState({
    this.imagePaths = const [],
    this.currentIndex = 0,
    this.rotation = 0,
    this.isProcessing = false,
  });

  CropSessionState copyWith({
    List<String>? imagePaths,
    int? currentIndex,
    double? rotation,
    bool? isProcessing,
  }) => CropSessionState(
    imagePaths: imagePaths ?? this.imagePaths,
    currentIndex: currentIndex ?? this.currentIndex,
    rotation: rotation ?? this.rotation,
    isProcessing: isProcessing ?? this.isProcessing,
  );
}

@riverpod
class CropSession extends _$CropSession {
  @override CropSessionState build() => const CropSessionState();

  void init(List<String> paths) => state = state.copyWith(imagePaths: paths);

  void setRotation(double degrees) => state = state.copyWith(rotation: degrees);

  void removePage(int index) {
    final updated = List<String>.from(state.imagePaths)..removeAt(index);
    state = state.copyWith(
      imagePaths: updated,
      currentIndex: state.currentIndex.clamp(0, updated.length - 1),
    );
  }

  /// Applies perspective warp (4 corners) + rotation to image at [index].
  /// Processing runs in a background isolate via compute() so the UI thread
  /// is never blocked regardless of image size.
  Future<void> applyCrop({
    required int index,
    required List<Offset> corners, // [TL, TR, BR, BL] in image coordinates
    required double rotation,
    required Size imageSize,
  }) async {
    state = state.copyWith(isProcessing: true);

    try {
      final dir = await getApplicationDocumentsDirectory();
      final outPath = '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final result = await compute(
        _cropInIsolate,
        _CropArgs(
          inputPath: state.imagePaths[index],
          outputPath: outPath,
          cornersFlat: [
            corners[0].dx, corners[0].dy,
            corners[1].dx, corners[1].dy,
            corners[2].dx, corners[2].dy,
            corners[3].dx, corners[3].dy,
          ],
          rotation: rotation,
        ),
      );

      final updated = List<String>.from(state.imagePaths)..[index] = result;
      state = state.copyWith(imagePaths: updated);
    } catch (e) {
      // Isolate failure (e.g. disk full, encode error): keep the original
      // image path so the user can retry instead of being stuck.
      debugPrint('applyCrop failed: $e');
    } finally {
      // Always clear the processing flag so the spinner never sticks.
      state = state.copyWith(isProcessing: false);
    }
  }
}
