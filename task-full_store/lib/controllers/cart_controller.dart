import 'package:get/get.dart';
import '../models/cart/cart_product.dart';

class CartController extends GetxController {
  final _items = <CartItem>[].obs;

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get total => _items
      .where((c) => c.prescriptionStatus != PrescriptionStatus.rejected)
      .fold(0.0, (s, c) => s + c.product.price * c.quantity);

  bool get canCheckout =>
      _items.isNotEmpty &&
      _items.every((c) =>
          c.prescriptionStatus == PrescriptionStatus.notRequired ||
          c.prescriptionStatus == PrescriptionStatus.approved);

  bool containsProduct(String id) => _items.any((c) => c.product.id == id);

  void addItem(CartProduct product, {String? prescriptionPath}) {
    final existing = _items.where((c) => c.product.id == product.id);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
      _items.refresh(); // مش بنضيف/بنحذف عنصر، فمحتاجين نقول للـ Obx يتحدث
    } else {
      _items.add(CartItem(
        product: product,
        prescriptionStatus: product.requiresPrescription
            ? PrescriptionStatus.pending
            : PrescriptionStatus.notRequired,
        prescriptionPath: prescriptionPath,
      ));
    }
  }

  void approveItem(String id) {
    _items.firstWhere((c) => c.product.id == id).prescriptionStatus =
        PrescriptionStatus.approved;
    _items.refresh();
  }

  void rejectItem(String id) {
    _items.firstWhere((c) => c.product.id == id).prescriptionStatus =
        PrescriptionStatus.rejected;
    _items.refresh();
  }

  void removeItem(String id) {
    _items.removeWhere((c) => c.product.id == id);
  }
  
  void clearCart() {
    _items.clear();
  }
}

