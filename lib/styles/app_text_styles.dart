import 'package:flutter/material.dart';
import '../consts/app_constants.dart';

/// أنماط النصوص المستخدمة في التطبيق
class AppTextStyles {
  // نص رأس الصفحة
  static const TextStyle pageHeader = TextStyle(
    color: Colors.black54,
    fontSize: AppConstants.mediumFontSize,
  );

  // عنوان رئيسي
  static const TextStyle mainTitle = TextStyle(
    color: Colors.black,
    fontSize: AppConstants.headerFontSize,
    fontWeight: FontWeight.bold,
  );

  // عناوين الأقسام
  static const TextStyle sectionTitle = TextStyle(
    color: Colors.black,
    fontSize: AppConstants.titleFontSize,
    fontWeight: FontWeight.w500,
  );

  // نص الأزرار
  static const TextStyle buttonText = TextStyle(
    color: Colors.black,
    fontSize: AppConstants.mediumFontSize,
    fontWeight: FontWeight.w500,
  );

  // نص الأزرار الكبيرة
  static const TextStyle largeButtonText = TextStyle(
    fontSize: AppConstants.titleFontSize,
    fontWeight: FontWeight.bold,
  );

  // نص فرعي
  static const TextStyle subtitle = TextStyle(
    color: Colors.black87,
    fontSize: AppConstants.mediumFontSize,
    fontWeight: FontWeight.w500,
  );

  // نص صغير
  static const TextStyle smallText = TextStyle(
    color: Colors.black,
    fontSize: AppConstants.smallFontSize,
  );

  // نص فاتح صغير
  static const TextStyle lightSmallText = TextStyle(
    color: Colors.white54,
    fontSize: AppConstants.smallFontSize,
  );

  // نص شعار near
  static const TextStyle nearLogo = TextStyle(
    color: Colors.black,
    fontSize: AppConstants.largeFontSize,
    fontWeight: FontWeight.bold,
  );
}
