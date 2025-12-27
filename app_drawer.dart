import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../strings/ar_strings.dart';
import '../screens/account_guard_screen.dart';
import '../screens/alerts_history_screen.dart';
import '../screens/about_screen.dart';
import '../screens/dashboard_screen.dart';
import '../services/whatsapp_service.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget _item(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.carbonBlue,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            const Icon(Icons.shield, color: AppTheme.neonGreen, size: 54),
            const SizedBox(height: 8),
            const Text(ArStrings.appName, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
            const Text(ArStrings.slogan, style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            const Divider(color: Colors.white24),
            Expanded(
              child: ListView(
                children: [
                  _item(context, Icons.dashboard, 'لوحة الأمان', () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen()));
                  }),
                  _item(context, Icons.notifications_active, 'حارس الحسابات', () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountGuardScreen()));
                  }),
                  _item(context, Icons.list_alt, 'سجل التنبيهات', () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AlertsHistoryScreen()));
                  }),
                  _item(context, Icons.info_outline, 'عن Pro-Tech', () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
                  }),
                  const Divider(color: Colors.white24),
                  ListTile(
                    leading: const Icon(Icons.whatsapp, color: AppTheme.neonGreen),
                    title: const Text(ArStrings.whatsappContact, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                    subtitle: const Text('لإضافة ملاحظة أو اقتراح', style: TextStyle(color: Colors.white70)),
                    onTap: () async {
                      Navigator.pop(context);
                      await WhatsAppService.openChat(
                        message: 'مرحبًا م/ أيمن سلام، لدي ملاحظة/اقتراح بخصوص تطبيق Pro-Tech:',
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                ArStrings.dontShareCodes,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
