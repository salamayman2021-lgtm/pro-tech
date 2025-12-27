import 'package:flutter/material.dart';
import '../strings/ar_strings.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/info_card.dart';
import '../widgets/primary_button.dart';
import 'alert_details_screen.dart';

enum SecurityLevel { excellent, medium, danger }

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  SecurityLevel level = SecurityLevel.excellent;

  String get levelText => switch (level) {
        SecurityLevel.excellent => 'ممتاز',
        SecurityLevel.medium => 'متوسط',
        SecurityLevel.danger => 'خطر',
      };

  Color get levelColor => switch (level) {
        SecurityLevel.excellent => AppTheme.neonGreen,
        SecurityLevel.medium => AppTheme.warningYellow,
        SecurityLevel.danger => AppTheme.dangerRed,
      };

  String get reasonText => switch (level) {
        SecurityLevel.excellent => 'لا توجد مؤشرات خطر حاليًا.',
        SecurityLevel.medium => 'تم رصد مؤشرات تتطلب الانتباه.',
        SecurityLevel.danger => 'مؤشرات عالية قد تؤثر على الخصوصية.',
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: const Text(ArStrings.appName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.carbonBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Row(
                  children: [
                    Icon(Icons.shield, color: AppTheme.neonGreen, size: 26),
                    SizedBox(width: 8),
                    Text(ArStrings.appName,
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                    SizedBox(width: 8),
                    Text(ArStrings.slogan, style: TextStyle(color: Colors.white70)),
                  ],
                ),
                SizedBox(height: 12),
                Text(ArStrings.homeHeadline,
                    style: TextStyle(color: Colors.white, fontSize: 16, height: 1.4, fontWeight: FontWeight.w700)),
                SizedBox(height: 6),
                Text(ArStrings.homeSub, style: TextStyle(color: Colors.white70, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 14),

          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(ArStrings.securityLevelTitle,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: levelColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: levelColor.withOpacity(0.5)),
                  ),
                  child: Center(
                    child: Text(levelText,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: levelColor)),
                  ),
                ),
                const SizedBox(height: 10),
                Text(reasonText, style: const TextStyle(fontSize: 14, height: 1.4)),
                const SizedBox(height: 12),
                PrimaryButton(
                  text: ArStrings.scanNow,
                  onPressed: () {
                    // Demo فقط: تبديل الحالة لمعاينة الواجهات
                    setState(() {
                      level = SecurityLevel.values[(level.index + 1) % SecurityLevel.values.length];
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(ArStrings.lastAlertTitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.warning_amber_rounded, color: AppTheme.warningYellow),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'السبب: تم رصد إشعار أمان من فيسبوك عن نشاط دخول\n'
                        'المعنى: قد يكون هناك شخص يحاول الوصول إلى حسابك.',
                        style: TextStyle(height: 1.4),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  text: ArStrings.viewDetails,
                  color: AppTheme.warningYellow,
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AlertDetailsScreen()));
                  },
                )
              ],
            ),
          ),

          const SizedBox(height: 14),
          Center(
            child: Text(
              ArStrings.designedBy,
              style: const TextStyle(color: AppTheme.warningYellow, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}
