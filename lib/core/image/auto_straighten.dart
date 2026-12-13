import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Auto-straighten for scanned pages: skew within +-15 degrees (projection
/// profile) and 90 degree sideways text. 180 degrees needs text recognition
/// and is not handled here.
class AutoStraighten {
  static const maxSkew = 15.0;

  /// Dark-pixel coordinates of a downscaled copy (width ~[side]).
  static (List<double>, List<double>, int, int) _darkPoints(img.Image src,
      {int side = 400}) {
    final scale = side / math.max(src.width, src.height);
    final small = scale < 1
        ? img.copyResize(src,
            width: (src.width * scale).round(),
            height: (src.height * scale).round())
        : src;
    final g = img.grayscale(small);
    var sum = 0;
    for (final p in g) {
      sum += p.r.toInt();
    }
    final thr = sum / (g.width * g.height) * 0.75;
    final xs = <double>[], ys = <double>[];
    for (final p in g) {
      if (p.r < thr) {
        xs.add(p.x.toDouble());
        ys.add(p.y.toDouble());
      }
    }
    return (xs, ys, g.width, g.height);
  }

  static double _variance(
      List<double> a, List<double> b, double deg, int size, bool rows) {
    final c = math.cos(deg * math.pi / 180), s = math.sin(deg * math.pi / 180);
    final bins = List<int>.filled(size * 2, 0);
    for (var i = 0; i < a.length; i++) {
      final v = rows ? b[i] * c - a[i] * s : a[i] * c + b[i] * s;
      final k = v.round() + size;
      if (k >= 0 && k < bins.length) bins[k]++;
    }
    final mean = a.length / bins.length;
    var var_ = 0.0;
    for (final n in bins) {
      var_ += (n - mean) * (n - mean);
    }
    return var_;
  }

  /// Skew of the text lines in degrees (0 if unsure); rotate by -skew to fix.
  static double estimateSkew(img.Image src) {
    final (xs, ys, w, h) = _darkPoints(src);
    if (xs.length < 200) return 0;
    final size = math.max(w, h);
    var best = 0.0, bestV = -1.0;
    for (var d = -maxSkew; d <= maxSkew; d += 0.5) {
      final v = _variance(xs, ys, d, size, true);
      if (v > bestV) {
        bestV = v;
        best = d;
      }
    }
    return best;
  }

  /// True when text lines run vertically (page lying on its side).
  static bool isSideways(img.Image src) {
    final (xs, ys, w, h) = _darkPoints(src);
    if (xs.length < 200) return false;
    final size = math.max(w, h);
    var rowBest = 0.0, colBest = 0.0;
    for (var d = -maxSkew; d <= maxSkew; d += 1.5) {
      rowBest = math.max(rowBest, _variance(xs, ys, d, size, true));
      colBest = math.max(colBest, _variance(xs, ys, d, size, false));
    }
    return colBest > rowBest * 1.3;
  }

  /// Rotates and fills the new corners with white (not black).
  static img.Image rotateOnWhite(img.Image src, double angle) {
    final rgba = src.convert(numChannels: 4);
    final rot = img.copyRotate(rgba,
        angle: angle, interpolation: img.Interpolation.linear);
    final canvas = img.Image(width: rot.width, height: rot.height, numChannels: 4);
    img.fill(canvas, color: img.ColorRgba8(255, 255, 255, 255));
    return img.compositeImage(canvas, rot).convert(numChannels: 3);
  }

  static img.Image straighten(img.Image src) {
    var out = img.bakeOrientation(src);
    if (isSideways(out)) out = img.copyRotate(out, angle: 90);
    final skew = estimateSkew(out);
    if (skew.abs() >= 0.5) {
      out = rotateOnWhite(out, -skew);
    }
    return out;
  }

  /// Straightens the file off the UI thread; returns the new path, or the
  /// original path when nothing changed or on any error.
  static Future<String> straightenFile(String path) async {
    try {
      return await compute(_run, path);
    } catch (_) {
      return path;
    }
  }

  static String _run(String path) {
    final decoded = img.decodeImage(File(path).readAsBytesSync());
    if (decoded == null) return path;
    final before = img.bakeOrientation(decoded);
    // Measure on a small copy: the projection search only needs ~400 px.
    final big = math.max(before.width, before.height);
    final small = big > 600
        ? (before.width >= before.height
            ? img.copyResize(before, width: 600)
            : img.copyResize(before, height: 600))
        : before;
    final sideways = isSideways(small);
    final upright = sideways ? img.copyRotate(small, angle: 90) : small;
    final skew = estimateSkew(upright);
    if (skew.abs() < 0.5 && !sideways) return path;
    var out = before;
    if (sideways) out = img.copyRotate(out, angle: 90);
    if (skew.abs() >= 0.5) out = rotateOnWhite(out, -skew);
    final dot = path.lastIndexOf('.');
    final target = '${dot < 0 ? path : path.substring(0, dot)}_s.jpg';
    File(target).writeAsBytesSync(img.encodeJpg(out, quality: 92));
    return target;
  }
}
