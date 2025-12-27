import 'package:flutter/material.dart';
import '../strings/ar_strings.dart';
import '../theme/app_theme.dart';
import '../widgets/info_card.dart';
import '../widgets/primary_button.dart';
import '../services/whatsapp_service.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(ArStrings.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Row(
                  children: [
                    Icon(Icons.shield, color: AppTheme.neonGreen),
                    SizedBox(width: 8),
                    Text(ArStrings.appName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    SizedBox(width: 8),
                    Text(ArStrings.slogan, style: TextStyle(color: Colors.black54)),
                  ],
                ),
                SizedBox(height: 10),
                Text(ArStrings.aboutDesc, style: TextStyle(height: 1.5)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              ArStrings.designedBy,
              style: const TextStyle(color: AppTheme.warningYellow, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            text: ArStrings.whatsappContact,
            onPressed: () async {
              await WhatsAppService.openChat(message: 'مرحبًا م/ أيمن سلام، لدي ملاحظة/اقتراح بخصوص تطبيق Pro-Tech:');
            },
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text(ArStrings.dontShareCodes, style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}
