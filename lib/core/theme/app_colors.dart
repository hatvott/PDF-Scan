import 'package:flutter/material.dart';

/// Style C "đậm, tương phản cao" (chọn 12/12/2026): nền tối, nhấn lá chanh.
abstract final class AppColors {
  /// Màu nhấn chính (nút, trạng thái chọn, khung ngắm).
  static const primary = Color(0xFFC8F169);
  /// Chữ/biểu tượng đặt trên nền màu nhấn.
  static const onPrimary = Color(0xFF0E1512);
  /// Xanh thương hiệu (icon, mảng màu lớn).
  static const brand = Color(0xFF147D64);
  static const primaryDark = Color(0xFF0A100D);
  static const background = Color(0xFF0E1512);
  static const surface = Color(0xFF17211C);
  static const textPrimary = Color(0xFFF2F7F4);
  static const textSecondary = Color(0xFF9DB0A6);
  static const border = Color(0xFF26352D);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
}
