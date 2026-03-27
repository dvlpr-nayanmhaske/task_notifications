import 'package:app_links/app_links.dart';
import 'package:get/get.dart';
import 'package:task11/services/route_helper.dart';

class DeepLinkService extends GetxService {
  final AppLinks _appLinks = AppLinks();

  Future<void> initDeepLinks() async {
    final uri = await _appLinks.getInitialLink();
    if (uri != null) {
      _handleLink(uri);
    }

    _appLinks.uriLinkStream.listen((uri) {
      _handleLink(uri);
    });
  }

  void _handleLink(Uri uri) {
    if (uri.path.contains("product-details")) {
      final id = uri.queryParameters['id'] ?? "";

      Get.toNamed(RouteHelper.getProductDetails(id));
    }
  }
}
