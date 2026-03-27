import 'package:get/get.dart';
import '../views/screens/home_screen.dart';
import '../views/screens/product_details_screen.dart';

class RouteHelper {
  static const home = "/";
  static const productDetails = "/product-details";

  static String getHome() => home;
  static String getProductDetails(String id) => "$productDetails?id=$id";

  static List<GetPage> routes = [
    GetPage(
      name: home,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: productDetails,
      page: () {
        final id = Get.parameters['id'];
        return ProductDetailsScreen(productId: id ?? "");
      },
    ),
  ];
}
