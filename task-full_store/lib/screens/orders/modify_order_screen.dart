import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../models/order/order_model.dart';
import '../../models/cart/cart_product.dart';
import '../../theme/app_theme.dart';
import '../../theme/theme_ext.dart';

class ModifyOrderScreen extends StatefulWidget {
  final Order order;

  const ModifyOrderScreen({super.key, required this.order});

  @override
  State<ModifyOrderScreen> createState() => _ModifyOrderScreenState();
}

class _ModifyOrderScreenState extends State<ModifyOrderScreen> {
  late List<CartItem> _items;
  late String _deliveryEstimate;
  late String _paymentMethod;
  late double _shipping;

  // key = value stored in Order model (English), label = translation key for display
  final List<Map<String, Object>> _deliveryOptions = [
  {'key': 'Standard Delivery', 'label': 'standard_delivery', 'sub': 'std_delivery_sub', 'cost': 0.0},
  {'key': 'Express Delivery', 'label': 'express_delivery', 'sub': 'express_delivery_sub', 'cost': 50.0},
];

  final List<Map<String, String>> _paymentOptions = [
  {'key': 'Credit / Debit Card', 'label': 'credit_debit_card'},
  {'key': 'InstaPay', 'label': 'instapay'},
  {'key': 'Digital Wallet', 'label': 'digital_wallet'},
];

  double get _subtotal =>
      _items.fold(0, (sum, i) => sum + i.product.price * i.quantity);

  double get _total => _subtotal + _shipping;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.order.items);
    _deliveryEstimate = widget.order.deliveryEstimate;
    _paymentMethod = widget.order.paymentMethod;
    _shipping = widget.order.shipping;
  }

  void _removeItem(int index) async {
    /*print('_removeItem called, index: $index');*/
  if (_items.length == 1) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('order_must_have_item'.tr),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    return;
  }

  final item = _items[index];

  final confirmed = await Get.dialog<bool>(
    AlertDialog(
      backgroundColor: context.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'remove_from_wishlist'.tr,
        style: TextStyle(color: context.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'remove_item_confirm'.tr,
        style: TextStyle(color: context.textSecondary, fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: Text('cancel'.tr, style: TextStyle(color: context.textSecondary)),
        ),
        TextButton(
          onPressed: () => Get.back(result: true),
          child: Text('remove'.tr,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
   /*print('confirmed: $confirmed');*/

  if (confirmed != true) return;
  /*print('removing item');*/

  setState(() => _items.removeAt(index));

  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(
      content: Text('item_removed'.tr,
          style: const TextStyle(fontWeight: FontWeight.w500)),
      duration: const Duration(seconds: 5),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      action: SnackBarAction(
        label: 'undo'.tr,
        textColor: Colors.white,
        onPressed: () => setState(() => _items.insert(index, item)),
      ),
    ));
}

  void _saveChanges() {
    final controller = Get.find<OrderController>();
    controller.updateOrder(Order(
      id: widget.order.id,
      items: _items,
      subtotal: _subtotal,
      shipping: _shipping,
      paymentMethod: _paymentMethod,
      deliveryEstimate: _deliveryEstimate,
      date: widget.order.date,
      status: widget.order.status,
    ));
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('order_updated'.tr),
        backgroundColor: AppTheme.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _cancelOrder() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'cancel_order'.tr,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Text('cancel_order_confirm'.trArgs([widget.order.id])),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'no'.tr,
              style: TextStyle(color: context.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.find<OrderController>().cancelOrder(widget.order.id);
              Get.back(); // يقفل الـ dialog
              Get.back(); // يقفل الـ ModifyOrderScreen ويرجع لـ Orders

              Get.snackbar(
              'order_cancelled_msg'.trArgs([widget.order.id]),
              '',
              titleText: Text(
                'order_cancelled_msg'.trArgs([widget.order.id]),
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
              ),
              messageText: const SizedBox.shrink(), // يلغي مساحة الـ message
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
                duration: const Duration(seconds: 5),
                borderRadius: 10,
                margin: const EdgeInsets.all(12),
                mainButton: TextButton(
                  onPressed: () {
                    Get.find<OrderController>().restoreOrder(widget.order.id);
                    Get.closeCurrentSnackbar();
                  },
                  child: Text(
                    'undo'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            },
            child: Text(
              'yes_cancel'.tr,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'modify_order'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── Order ID ──────────────────────────
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: context.primaryLightColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(children: [
                      const Icon(Icons.receipt_long_outlined,
                          color: AppTheme.primary, size: 18),
                      const SizedBox(width: 10),
                      Text(
                        widget.order.id,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
                    ]),
                  ),

                  const SizedBox(height: 24),

                  // ─── Items ─────────────────────────────
                  _sectionTitle('items_in_order'.tr),
                  const SizedBox(height: 10),
                  ..._items.asMap().entries.map((e) => _ItemTile(
                        item: e.value,
                        onRemove: () { _removeItem(e.key); },
                      )),

                  const SizedBox(height: 24),

                  // ─── Delivery ──────────────────────────
                  _sectionTitle('delivery_option'.tr),
                  const SizedBox(height: 10),
                  ..._deliveryOptions.map((opt) {
                    final isSelected = _deliveryEstimate == opt['key'];
                    return GestureDetector(
                      onTap: () => setState(() {
                        _deliveryEstimate = opt['key'] as String;
                        _shipping = opt['cost'] as double;
                      }),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: context.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primary
                                : context.borderColor,
                            width: isSelected ? 1.8 : 1,
                          ),
                        ),
                        child: Row(children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (opt['label'] as String).tr,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: context.textPrimary,
                                  ),
                                ),
                                Text(
                                  (opt['sub'] as String).tr,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: context.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            (opt['cost'] as double) == 0
                                ? 'free'.tr
                                : 'EGP ${(opt['cost'] as double).toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: (opt['cost'] as double) == 0
                                  ? AppTheme.success
                                  : context.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          _RadioCircle(isSelected: isSelected),
                        ]),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // ─── Payment ───────────────────────────
                  _sectionTitle('payment_method'.tr),
                  const SizedBox(height: 10),
                  ..._paymentOptions.map((opt) {
                    final isSelected = _paymentMethod == opt['key'];
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _paymentMethod = opt['key']!),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: context.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primary
                                : context.borderColor,
                            width: isSelected ? 1.8 : 1,
                          ),
                        ),
                        child: Row(children: [
                          Icon(
                            _paymentIcon(opt['key']!),
                            color: isSelected
                                ? AppTheme.primary
                                : context.textSecondary,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              opt['label']!.tr,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: context.textPrimary,
                              ),
                            ),
                          ),
                          _RadioCircle(isSelected: isSelected),
                        ]),
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // ─── Total ─────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: context.borderColor),
                    ),
                    child: Column(children: [
                      _TotalLine(
                        label: 'subtotal_items'.trArgs([
                          _items
                              .fold(0, (s, i) => s + i.quantity)
                              .toString()
                        ]),
                        value: 'EGP ${_subtotal.toStringAsFixed(2)}',
                      ),
                      const SizedBox(height: 8),
                      _TotalLine(
                        label: 'shipping'.tr,
                        value: _shipping == 0
                            ? 'free'.tr
                            : 'EGP ${_shipping.toStringAsFixed(2)}',
                        valueColor: _shipping == 0 ? AppTheme.success : null,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Divider(height: 1, color: context.borderColor),
                      ),
                      _TotalLine(
                        label: 'total'.tr,
                        value: 'EGP ${_total.toStringAsFixed(2)}',
                        isBold: true,
                        valueColor: AppTheme.primary,
                      ),
                    ]),
                  ),

                  const SizedBox(height: 24),

                  // ─── Cancel Order ──────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: _cancelOrder,
                      icon: const Icon(Icons.cancel_outlined,
                          color: Colors.red, size: 18),
                      label: Text(
                        'cancel_order'.tr,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Save Button ──────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            color: context.cardColor,
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  'save_changes'.tr,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: context.textPrimary,
        ),
      );

  IconData _paymentIcon(String method) => switch (method) {
        'Credit / Debit Card' => Icons.credit_card,
        'InstaPay' => Icons.send_to_mobile_outlined,
        _ => Icons.account_balance_wallet_outlined,
      };
}

// ─── Item Tile ────────────────────────────────────────────────────────────────

class _ItemTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;

  const _ItemTile({required this.item, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.borderColor),
      ),
      child: Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: item.product.imageAsset != null
              ? Image.asset(
                  item.product.imageAsset!,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _placeholder(),
                )
              : _placeholder(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.product.name,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: context.textPrimary,
                ),
              ),
              Text(
                '${'qty'.tr}: ${item.quantity}  •  EGP ${(item.product.price * item.quantity).toStringAsFixed(2)}',
                style: TextStyle(fontSize: 12, color: context.textSecondary),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onRemove,
          icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ]),
    );
  }

  Widget _placeholder() => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: item.product.imageColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(item.product.imagePlaceholder,
              style: const TextStyle(fontSize: 18)),
        ),
      );
}

// ─── Radio Circle ─────────────────────────────────────────────────────────────

class _RadioCircle extends StatelessWidget {
  final bool isSelected;

  const _RadioCircle({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppTheme.primary : context.borderColor,
          width: 2,
        ),
        color: isSelected ? AppTheme.primary : Colors.transparent,
      ),
      child: isSelected
          ? const Icon(Icons.check, color: Colors.white, size: 12)
          : null,
    );
  }
}

// ─── Total Line ───────────────────────────────────────────────────────────────

class _TotalLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  const _TotalLine({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 15 : 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: context.textPrimary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor ?? context.textPrimary,
          ),
        ),
      ],
    );
  }
}