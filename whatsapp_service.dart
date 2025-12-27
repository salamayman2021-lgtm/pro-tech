import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {
  // رقم المالك بصيغة دولية بدون +
  static const String ownerNumber = '967776849503';

  static Uri buildUrl({String? message}) {
    final base = 'https://wa.me/$ownerNumber';
    if (message == null || message.trim().isEmpty) return Uri.parse(base);
    final encoded = Uri.encodeComponent(message);
    return Uri.parse('$base?text=$encoded');
  }

  static Future<void> openChat({String? message}) async {
    final uri = buildUrl(message: message);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
