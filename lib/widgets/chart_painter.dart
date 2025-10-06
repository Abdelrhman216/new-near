import 'package:flutter/material.dart';

/// رسام الرسم البياني المخصص
/// يرسم خط بياني مع منطقة مملوءة
class ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    _drawChart(canvas, size);
  }

  /// رسم الرسم البياني
  void _drawChart(Canvas canvas, Size size) {
    final fillPaint = _createFillPaint();
    final linePaint = _createLinePaint();
    final points = _generateDataPoints(size);

    _drawFilledArea(canvas, points, fillPaint, size);
    _drawLine(canvas, points, linePaint);
  }

  /// إنشاء paint للمنطقة المملوءة
  Paint _createFillPaint() {
    return Paint()
      ..color = Colors.blue.withOpacity(0.3)
      ..style = PaintingStyle.fill;
  }

  /// إنشاء paint للخط
  Paint _createLinePaint() {
    return Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
  }

  /// توليد نقاط البيانات
  List<Offset> _generateDataPoints(Size size) {
    return [
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.2, size.height * 0.6),
      Offset(size.width * 0.4, size.height * 0.7),
      Offset(size.width * 0.6, size.height * 0.4),
      Offset(size.width * 0.8, size.height * 0.3),
      Offset(size.width, size.height * 0.2),
    ];
  }

  /// رسم المنطقة المملوءة
  void _drawFilledArea(
    Canvas canvas,
    List<Offset> points,
    Paint paint,
    Size size,
  ) {
    final path = Path();
    path.moveTo(0, size.height);

    for (final point in points) {
      path.lineTo(point.dx, point.dy);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  /// رسم الخط
  void _drawLine(Canvas canvas, List<Offset> points, Paint paint) {
    final linePath = Path();
    linePath.moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(linePath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
