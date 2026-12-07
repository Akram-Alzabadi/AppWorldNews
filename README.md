# World News

تطبيق أخبار مبني باستخدام **Flutter** و**Dart**. يضم المشروع شاشات تمهيدية وصفحات للتنقل بين الصفحة الرئيسية والإشعارات والإعدادات.

## المزايا والبنية الحالية

- شاشة بدء وشاشات تعريفية للمستخدم.
- تنقل سفلي بين:
  - الصفحة الرئيسية
  - الإشعارات
  - الإعدادات
- تنظيم الشاشات والملفات ضمن مجلدات منفصلة داخل `lib`.
- استخدام **GetX** لإعداد التطبيق والتنقل بين الصفحات.
- حفظ التفضيلات محليًا باستخدام `shared_preferences` ضمن اعتماديات المشروع.

> ملاحظة: لا يوضح الكود الحالي إعداد خدمة أو واجهة API لجلب الأخبار؛ لذلك قد تحتاج إلى إضافة مصدر بيانات للأخبار إذا أردت عرض أخبار مباشرة.

## المتطلبات

- تثبيت [Flutter](https://docs.flutter.dev/get-started/install).
- تثبيت Dart SDK المتوافق مع إصدار Flutter المستخدم.

## تشغيل المشروع

استنسخ المستودع:

```bash
git clone https://github.com/Akram-Alzabadi/AppWorldNews.git
cd AppWorldNews
```

نزّل الاعتماديات:

```bash
flutter pub get
```

شغّل التطبيق على جهاز أو محاكي متصل:

```bash
flutter run
```

## بناء التطبيق

لبناء نسخة Android:

```bash
flutter build apk
```

## الاعتماديات الرئيسية

- `get`
- `introduction_screen`
- `smart_onboarding`
- `dots_indicator`
- `shared_preferences`
- `cupertino_icons`

## هيكل المشروع

```text
lib/
├── core/
├── home_page/
├── home_screen/
├── news_details/
├── notifications/
├── onboarding/
├── settings/
├── splash_screen/
└── main.dart

assets/
└── images/
```

## الترخيص

لم يُحدّد ترخيص للمشروع حتى الآن.