import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class Method {
  launchURL(String link) async {
    var url = link;
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  launchCaller() async {
    const url = "tel:0000000000";
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  launchEmail() async {
    if (await canLaunchUrlString("mailto:info.pixiepedia@gmail.com")) {
      final Uri params = Uri(
        scheme: 'mailto',
        path: 'info.pixiepedia@gmail.com',
        query:
            'subject=App Feedback&body=Hey there, I wanted to share some features/issues with Pixiepedia App.\nHere are the details:\n',
      );
      await launchUrl(params);
    } else {
      throw 'Could not launch';
    }
  }
}
