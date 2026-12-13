<div align="center">

# 🌍 World News

<p dir="rtl" align="right">
تطبيق إخباري عصري مبني باستخدام <bdi dir="ltr">Flutter</bdi> و<bdi dir="ltr">Dart</bdi>، بتصميم أنيق وسهل الاستخدام لمتابعة الأخبار والتنقل بين الأقسام المختلفة.
</p>

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![GetX](https://img.shields.io/badge/GetX-State%20Management-purple)](https://pub.dev/packages/get)
[![Open Source](https://img.shields.io/badge/Status-Open%20Source-brightgreen)]()

</div>

<h2 dir="rtl" align="right">✨ نبذة عن التطبيق</h2>

<p dir="rtl" align="right">
<bdi dir="ltr">World News</bdi> هو تطبيق إخباري يقدّم تجربة تصفح بسيطة وجذابة. يركز المشروع على تصميم منظم وتنقل سلس وتجربة استخدام مريحة عبر عدة شاشات متخصصة.
</p>

<p dir="rtl" align="right">
يوفر التطبيق أساسًا مناسبًا للتطوير، مع صفحات للصفحة الرئيسية وتفاصيل الأخبار والبحث والإشعارات والإعدادات.
</p>

<h2 dir="rtl" align="right">📸 لقطات من التطبيق</h2>

<p align="center">
  <img src="assets/screenshots/splash.jpg" width="140" />
  <img src="assets/screenshots/onboarding_1.jpg" width="150" />
  <img src="assets/screenshots/onboarding_2.jpg" width="150" />
  <img src="assets/screenshots/onboarding_3.jpg" width="150" />
  <img src="assets/screenshots/onboarding_4.jpg" width="150" />
  <img src="assets/screenshots/onboarding_5.jpg" width="150" />
</p>

<h2 dir="rtl" align="right">🚀 المميزات</h2>

<ul dir="rtl" align="right">
  <li>شاشة بداية <bdi dir="ltr">Splash Screen</bdi>.</li>
  <li>شاشات تعريفية <bdi dir="ltr">Onboarding</bdi> للمستخدم.</li>
  <li>تنقل بين صفحات التطبيق باستخدام <bdi dir="ltr">GetX</bdi>.</li>
  <li>صفحات للصفحة الرئيسية وتفاصيل الخبر والبحث والإشعارات والإعدادات.</li>
  <li>حفظ التفضيلات باستخدام <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>مكونات مشتركة وألوان وخطوط مخصصة.</li>
</ul>

<h2 dir="rtl" align="right">🛠️ التقنيات المستخدمة</h2>

<div dir="ltr" align="center">

<code>Flutter</code> · <code>Dart</code> · <code>GetX</code> · <code>HTTP</code> · <code>Shared Preferences</code> · <code>Introduction Screen</code> · <code>Smart Onboarding</code> · <code>Dots Indicator</code>

</div>

<h2 dir="rtl" align="right">📱 شاشات التطبيق</h2>

<ul dir="rtl" align="right">
  <li>شاشة البداية — <bdi dir="ltr">Splash Screen</bdi>.</li>
  <li>الشاشات التعريفية — <bdi dir="ltr">Onboarding</bdi>.</li>
  <li>الصفحة الرئيسية وتفاصيل الخبر.</li>
  <li>البحث والإشعارات والإعدادات.</li>
</ul>

<h2 dir="rtl" align="right">🧰 المتطلبات</h2>

<ul dir="rtl" align="right">
  <li>حزمة تطوير <bdi dir="ltr">Flutter SDK</bdi>.</li>
  <li>محرر برمجي مثل <bdi dir="ltr">VS Code</bdi> أو <bdi dir="ltr">Android Studio</bdi>.</li>
  <li>جهاز أو محاكي أندرويد أو iOS.</li>
</ul>

<p dir="rtl" align="right">تحقق من إعداد بيئة التطوير بالأوامر التالية:</p>

```bash
flutter doctor
flutter --version
```

<h2 dir="rtl" align="right">▶️ تشغيل المشروع</h2>

<p dir="rtl" align="right">استنسخ المستودع ثم انتقل إلى مجلد المشروع:</p>

```bash
git clone https://github.com/Akram-Alzabadi/AppWorldNews.git
cd AppWorldNews
```

<p dir="rtl" align="right">حمّل الاعتماديات وشغّل التطبيق:</p>

```bash
flutter pub get
flutter run
```

<h2 dir="rtl" align="right">📦 الاعتماديات الرئيسية</h2>

<div dir="ltr" align="left">

```text
get
http
shared_preferences
introduction_screen
smart_onboarding
dots_indicator
cupertino_icons
```

</div>

<h2 dir="rtl" align="right">📂 هيكل المشروع</h2>

<div dir="ltr" align="left">

```text
lib/
├── core/
│   ├── shared_widgets/
│   ├── thems/
│   └── utils/
├── splash_screen/
├── onboarding/
├── home_page/
├── home_screen/
├── news_details/
├── search_page/
├── notifications/
├── settings/
├── Test/
└── main.dart

assets/
├── images/
└── fonts/
```

</div>

<h2 dir="rtl" align="right">🔮 أفكار للتطوير</h2>

<ul dir="rtl" align="right">
  <li>ربط التطبيق بواجهة أخبار مباشرة <bdi dir="ltr">API</bdi>.</li>
  <li>تصنيف الأخبار حسب الدولة والموضوع.</li>
  <li>تحسين البحث وإضافة الأخبار المفضلة.</li>
  <li>إضافة الإشعارات الفورية والوضع الليلي.</li>
  <li>إتاحة مشاركة الأخبار وتسجيل الدخول.</li>
  <li>إضافة اختبارات <bdi dir="ltr">Widget</bdi> وتحسين إدارة الحالة.</li>
</ul>

<h2 dir="rtl" align="right">🤝 المساهمة</h2>

<p dir="rtl" align="right">المساهمات مرحب بها. يمكنك عمل <bdi dir="ltr">Fork</bdi> للمستودع، إنشاء فرع جديد، ثم إرسال <bdi dir="ltr">Pull Request</bdi> يوضح التغييرات.</p>

<p dir="rtl" align="right">قبل إرسال التعديلات، شغّل التحليل والاختبارات:</p>

```bash
flutter analyze
flutter test
```

<h2 dir="rtl" align="right">🧪 بناء التطبيق</h2>

<p dir="rtl" align="right">لإنشاء نسخة <bdi dir="ltr">APK</bdi> لنظام أندرويد:</p>

```bash
flutter build apk
```

<p dir="rtl" align="right">لبناء نسخة الويب:</p>

```bash
flutter build web
```

<hr>

<p dir="rtl" align="center">
إذا أعجبك المشروع، أضف نجمة ⭐ وشاركه مع مطوري <bdi dir="ltr">Flutter</bdi> الآخرين.
<br>
صُمم وأُنشئ باستخدام <bdi dir="ltr">Flutter</bdi> ❤️
</p>
