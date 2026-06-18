import 'package:flutter/material.dart';

/// Provides screen-size-relative sizing helpers.
/// Usage: final r = Responsive.of(context);
///        r.sp(14)   → scaled font size
///        r.w(16)    → scaled horizontal spacing / width
///        r.h(16)    → scaled vertical spacing / height
///        r.icon(24) → scaled icon size
class Responsive {
  final double _width;
  final double _height;
  // Design baseline is 390×844 (iPhone 14 / mid-range Android)
  static const double _baseWidth = 390.0;
  static const double _baseHeight = 844.0;

  const Responsive._(this._width, this._height);

  factory Responsive.of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Responsive._(size.width, size.height);
  }

  /// Scale relative to screen width.
  double w(double size) => size * (_width / _baseWidth);

  /// Scale relative to screen height.
  double h(double size) => size * (_height / _baseHeight);

  /// Scale font size (uses width ratio, clamped to avoid extreme sizes).
  double sp(double size) => (size * (_width / _baseWidth)).clamp(size * 0.75, size * 1.35);

  /// Scale icon size.
  double icon(double size) => w(size);

  /// Whether the screen is considered compact (phone-sized).
  bool get isCompact => _width < 600;

  /// Whether the screen is considered medium (tablet portrait / large phone).
  bool get isMedium => _width >= 600 && _width < 900;

  /// Whether the screen is considered expanded (tablet landscape / desktop).
  bool get isExpanded => _width >= 900;
}
