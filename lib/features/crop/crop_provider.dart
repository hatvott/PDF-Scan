// lib/features/crop/crop_provider.dart
import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:image/image.dart' as img;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path_provider/path_provider.dart';

part 'crop_provider.g.dart';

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
  /// Saves result as new JPEG and replaces the path in state.
  Future<void> applyCrop({
    required int index,
    required List<Offset> corners, // [TL, TR, BR, BL] in image coordinates
    required double rotation,
    required Size imageSize,
  }) async {
    state = state.copyWith(isProcessing: true);

    final inputBytes = await File(state.imagePaths[index]).readAsBytes();
    img.Image? image = img.decodeImage(inputBytes);
    if (image == null) { state = state.copyWith(isProcessing: false); return; }

    // 1. Perspective warp via copyRectify
    image = img.copyRectify(
      image,
      topLeft: img.Point(corners[0].dx.toInt(), corners[0].dy.toInt()),
      topRight: img.Point(corners[1].dx.toInt(), corners[1].dy.toInt()),
      bottomRight: img.Point(corners[2].dx.toInt(), corners[2].dy.toInt()),
      bottomLeft: img.Point(corners[3].dx.toInt(), corners[3].dy.toInt()),
    );

    // 2. Rotation
    if (rotation != 0) {
      image = img.copyRotate(image, angle: rotation);
    }

    // 3. Save output
    final dir = await getApplicationDocumentsDirectory();
    final outPath = '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(outPath).writeAsBytes(img.encodeJpg(image, quality: 92));

    final updated = List<String>.from(state.imagePaths)..[index] = outPath;
    state = state.copyWith(imagePaths: updated, isProcessing: false);
  }
}
