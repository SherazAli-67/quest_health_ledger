import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherHelper {
  static Future<void> launchAppUrl({required String url}) async {
    debugPrint("Url clicked");
    Uri launchUri = Uri.parse(url);
    if(await canLaunchUrl(launchUri)){
      await launchUrl(launchUri);
    }
  }
}