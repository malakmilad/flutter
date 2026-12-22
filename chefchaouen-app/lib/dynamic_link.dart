import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:share/share.dart';

class DynamicLink {
  Future<String> createLink({String? refCode}) async {
    final String url = "https://chefchaoun?ref=$refCode";

    final DynamicLinkParameters parameters = DynamicLinkParameters(
      androidParameters: AndroidParameters(
        packageName: "com.chefef432.app",
        minimumVersion: 0,
      ),
      iosParameters: IOSParameters(
        bundleId: "com.chefef432.app",
        minimumVersion: "0",
      ),
      link: Uri.parse(url),
      uriPrefix: "https://chefchaoun.page.link",
    );
    final FirebaseDynamicLinks links = await FirebaseDynamicLinks.instance;
    final reflink = await links.buildShortLink(parameters);
    return reflink.shortUrl.toString();
  }

  void initDynamicLick() async {
    final instanceLink = await FirebaseDynamicLinks.instance.getInitialLink();
    if (instanceLink != null) {
      final Uri refLink = instanceLink.link;
      Share.share("this is thr link ${refLink.data}");
    }
  }
}
