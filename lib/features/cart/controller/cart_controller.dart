import 'package:get/get.dart';
import '../model/cart_model.dart';

class CartController extends GetxController {
  RxList<CartItem> cartItems = <CartItem>[].obs;

  /// ➕ Add to cart
  void addToCart(Map product) {
    final index = cartItems.indexWhere((e) => e.id == product['id']);

    if (index != -1) {
      cartItems[index].quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(
        CartItem(
          id: product['id'],
          title: product['title'],
          price: product['price'].toDouble(),
          image: product['thumbnail'],
        ),
      );
    }

    Get.snackbar("Success", "Added to cart");
  }

  void removeFromCart(int id) {
    cartItems.removeWhere((e) => e.id == id);
  }

  double get totalPrice {
    return cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }
}
