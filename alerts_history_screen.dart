import 'package:flutter/material.dart';
import '../strings/ar_strings.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import 'alert_details_screen.dart';

class AlertsHistoryScreen extends StatelessWidget {
  const AlertsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(ArStrings.alertsHistoryTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _row(context, AppTheme.dangerRed, 'محاولة دخول محتملة', 'فيسبوك', 'قبل 1 ساعة'),
          _row(context, AppTheme.warningYellow, 'نشاط غير معتاد', 'جوجل', 'أمس'),
          _row(context, AppTheme.neonGreen, 'لا يوجد خطر', 'فحص سريع', 'اليوم'),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, Color color, String title, String source, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlertDetailsScreen())),
        child: InfoCard(
          child: Row(
            children: [
              Container(
                width: 12,
                height: 48,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text('المصدر: $source', style: const TextStyle(height: 1.3)),
                ]),
              ),
              Text(time, style: const TextStyle(color: Colors.black54)),
            ],
          ),
        ),
      ),
    );
  }
}
