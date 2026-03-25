import 'package:ecom/features/cart/controller/cart_controller.dart';
import 'package:get/get.dart';
import '../network/api_client.dart';
import '../../features/auth/controller/auth_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiClient());
    Get.put(CartController());

    Get.lazyPut<AuthController>(() => AuthController());
  }
}
