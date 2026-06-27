import '../cart/cart_product.dart';

class WishlistItem {
  final CartProduct product;
  final String category;
  final bool isInStock;

  const WishlistItem({
    required this.product,
    required this.category,
    this.isInStock = true,
  });
}
