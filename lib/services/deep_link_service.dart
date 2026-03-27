import 'package:get/get.dart';
import 'package:app_links/app_links.dart';

import 'route_helper.dart';

class DeepLinkService extends GetxService {
  final AppLinks _appLinks = AppLinks();

  Future<void> initDeepLinks() async {
    // 🔥 1. HANDLE TERMINATED STATE
    final uri = await _appLinks.getInitialLink();

    if (uri != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _handleLink(uri);
      });
    }

    // 🔥 2. HANDLE RUNNING STATE
    _appLinks.uriLinkStream.listen((uri) {
      _handleLink(uri);
    });
  }

  // 🔥 CENTRAL HANDLER (REUSABLE)
  void _handleLink(Uri uri) {
    print("Deep Link Received: $uri");

    if (uri.path.contains("/product") || uri.path.contains("/product-details")) {
      final id = uri.queryParameters['id'] ?? "";

      _navigateToProduct(id);
    }
  }

  // 🔥 COMMON NAVIGATION METHOD
  void _navigateToProduct(String id) {
    // Ensure navigation happens after UI is ready
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.toNamed(RouteHelper.getProductDetails(id));
    });
  }
}
