# Near App - هيكل المشروع

## 📁 بنية المشروع

```
lib/
├── consts/           # الثوابت
│   ├── app_constants.dart
│   └── Colors.dart
├── styles/           # الأنماط
│   └── app_text_styles.dart
├── widgets/          # الويدجتات
│   ├── analytics_widget.dart
│   ├── chart_painter.dart
│   ├── custom_bottom_navigation_widget.dart
│   ├── near_card_widget.dart
│   ├── page_header_widget.dart
│   ├── rms_widget.dart
│   └── widgets.dart  # ملف التصدير
├── screens/          # الشاشات
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── near_screen.dart
│   └── splash_screen.dart
└── main.dart
```

## 🔧 الويدجتات الرئيسية

### 1. PageHeaderWidget
- عرض عنوان الصفحة
- عرض العنوان الرئيسي للتطبيق

### 2. NearCardWidget
- كارد Near الرئيسي
- شعار near
- زر Start near
- النص التوضيحي

### 3. RMSWidget
- أزرار Add to Near و Favorites
- تصميم موحد للأزرار

### 4. AnalyticsWidget
- معلومات التحليلات
- الرسم البياني المخصص
- dropdown للفترة الزمنية

### 5. CustomBottomNavigationWidget
- شريط التنقل السفلي
- أيقونات التنقل
- الدائرة الحمراء

### 6. ChartPainter
- رسام الرسم البياني المخصص
- خط بياني مع منطقة مملوءة

## 📚 الملفات المساعدة

### AppConstants
- جميع الثوابت المستخدمة في التطبيق
- أحجام الخطوط والأيقونات
- المسافات والأرقام

### AppTextStyles
- جميع أنماط النصوص
- تصاميم موحدة للنصوص

## 🎯 مميزات الهيكل الجديد

- **تنظيم أفضل**: كل ويدجت في ملف منفصل
- **إعادة استخدام**: ويدجتات قابلة للاستخدام في أماكن متعددة
- **سهولة الصيانة**: تعديل جزء واحد دون تأثير على الباقي
- **قابلية القراءة**: كود واضح ومنظم
- **اختبار أسهل**: اختبار كل ويدجت بشكل منفصل
- **توثيق شامل**: تعليقات وتوثيق لكل جزء

## 🚀 أفضل الممارسات المطبقة

1. **Separation of Concerns**: فصل المسؤوليات
2. **Single Responsibility Principle**: مبدأ المسؤولية الواحدة
3. **DRY (Don't Repeat Yourself)**: عدم تكرار الكود
4. **Consistent Naming**: تسمية موحدة
5. **Documentation**: توثيق شامل
6. **Performance Optimization**: تحسين الأداء
