import 'package:get/get.dart';
import '../models/wishlist/wishlist_item.dart';
import '../models/cart/cart_product.dart';

class WishlistController extends GetxController {
  final items = <WishlistItem>[].obs;

  bool isInWishlist(String productId) =>
      items.any((i) => i.product.id == productId);

  void toggle(CartProduct product, {String category = '', bool isInStock = true}) {
    if (isInWishlist(product.id)) {
      items.removeWhere((i) => i.product.id == product.id);
    } else {
      items.add(WishlistItem(
        product: product,
        category: category,
        isInStock: isInStock,
      ));
    }
  }

  void remove(String productId) =>
      items.removeWhere((i) => i.product.id == productId);

  void clear() => items.clear();
}
