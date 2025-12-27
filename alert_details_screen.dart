import 'package:flutter/material.dart';
import '../strings/ar_strings.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/primary_button.dart';

class AlertDetailsScreen extends StatelessWidget {
  const AlertDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(ArStrings.alertTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: AppTheme.warningYellow, size: 28),
                    const SizedBox(width: 10),
                    const Text('مستوى الخطورة: متوسط',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(ArStrings.reason, style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                const Text('تم رصد إشعار أمان يشير إلى محاولة تسجيل دخول أو تحقق.', style: TextStyle(height: 1.4)),
                const SizedBox(height: 12),
                const Text(ArStrings.meaning, style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                const Text('قد يكون هناك شخص يحاول الوصول إلى حسابك من جهاز آخر أو العبث بإعداداته.',
                    style: TextStyle(height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('ماذا تفعل الآن؟', style: TextStyle(fontWeight: FontWeight.w900)),
                SizedBox(height: 8),
                Text('• راجع إعدادات الأمان داخل التطبيق المرتبط.'),
                Text('• لا تشارك أي رمز تحقق مع أي شخص.'),
                Text('• فعّل التحقق بخطوتين.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(text: ArStrings.openRelatedApp, onPressed: () {}),
          const SizedBox(height: 10),
          PrimaryButton(text: ArStrings.quickGuide, color: AppTheme.warningYellow, onPressed: () {}),
        ],
      ),
    );
  }
}
