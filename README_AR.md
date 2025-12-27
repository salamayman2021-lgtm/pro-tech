# Pro-Tech (Android) – مشروع Flutter جاهز (واجهة + قائمة جانبية + واتساب)

هذا المشروع يجهّز لك واجهات Pro-Tech:
- Dashboard (الرئيسية)
- Alert Details (تفاصيل التنبيه)
- Account Guard (حارس الحسابات)
- Alerts History (سجل التنبيهات)
- About (عن التطبيق)
- Side Drawer (القائمة الجانبية) مع زر واتساب: +967776849503
- إظهار: "صمّم هذا التطبيق: م/ أيمن سلام" باللون الأصفر.

> هذا المشروع واجهات فقط (UI Prototype). لا يحذف ولا يتصرف تلقائيًا.

## المتطلبات
- Flutter SDK
- Android Studio (Android SDK)

تحقق:
```bash
flutter doctor
```

## تشغيل المشروع
داخل مجلد المشروع:
```bash
flutter pub get
flutter run
```

## إخراج APK للتثبيت
```bash
flutter build apk --release
```
ستجد الملف:
`build/app/outputs/flutter-apk/app-release.apk`

## تعديل النصوص/الإملاء
`lib/src/strings/ar_strings.dart`

## تعديل رقم واتساب أو الرسالة
`lib/src/services/whatsapp_service.dart`
