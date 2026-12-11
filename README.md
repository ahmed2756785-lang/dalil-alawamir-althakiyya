# دليل الأوامر الذكية

تطبيق Flutter عربي (RTL) يساعد على هندسة الأوامر وكتابة Prompt احترافي، مع منشئ أوامر ومكتبة قوالب ومقارنة بين الأمر الضعيف والاحترافي.

## المتطلبات
- Flutter 3.24.5 أو أحدث على قناة stable
- Java 17 لبناء Android

## التشغيل محلياً
```bash
flutter create . --platforms=android --org com.ahmedali --project-name dalil_alawamer
flutter pub get
flutter run
```

## بناء APK
```bash
flutter build apk --release
```
سيظهر الملف في:
`build/app/outputs/flutter-apk/app-release.apk`

## البناء التلقائي
كل Push إلى main أو master يشغّل GitHub Actions. افتح تبويب Actions ثم اختر آخر عملية ناجحة ونزّل Artifact باسم **Dalil-Alawamer-APK**.

اسم ملف APK داخل Artifact: `Dalil-Alawamer.apk`

## المطور
أحمد علي الأحرق
