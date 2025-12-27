import 'package:flutter/material.dart';
import '../strings/ar_strings.dart';
import '../widgets/info_card.dart';
import '../widgets/primary_button.dart';

class AccountGuardScreen extends StatefulWidget {
  const AccountGuardScreen({super.key});

  @override
  State<AccountGuardScreen> createState() => _AccountGuardScreenState();
}

class _AccountGuardScreenState extends State<AccountGuardScreen> {
  bool fb = true;
  bool google = true;
  bool tiktok = false;
  bool telegram = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(ArStrings.accountGuardTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ArStrings.accountGuardDesc, style: TextStyle(fontWeight: FontWeight.w800, height: 1.4)),
                SizedBox(height: 8),
                Text(ArStrings.privacyNote, style: TextStyle(height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          InfoCard(
            child: Column(
              children: [
                SwitchListTile(
                  value: fb,
                  onChanged: (v) => setState(() => fb = v),
                  title: const Text('Facebook / Instagram'),
                ),
                SwitchListTile(
                  value: google,
                  onChanged: (v) => setState(() => google = v),
                  title: const Text('Google / Gmail'),
                ),
                SwitchListTile(
                  value: tiktok,
                  onChanged: (v) => setState(() => tiktok = v),
                  title: const Text('TikTok'),
                ),
                SwitchListTile(
                  value: telegram,
                  onChanged: (v) => setState(() => telegram = v),
                  title: const Text('Telegram'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(text: ArStrings.enableGuard, onPressed: () {}),
        ],
      ),
    );
  }
}
