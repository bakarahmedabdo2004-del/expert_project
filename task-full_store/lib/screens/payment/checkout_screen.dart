import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../controllers/cart_controller.dart';
import '../../models/cart/cart_product.dart';
import '../../widgets/payment/check_out/checkout_exports.dart';
import '../orders/order_status.dart';

class CheckoutScreen extends StatefulWidget {
  final List<CartItem>? buyNowItems;

  const CheckoutScreen({super.key, this.buyNowItems});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CartController _cart = Get.find<CartController>();
  DeliveryOption _selectedDelivery = DeliveryOption.standard;
  PaymentMethod _selectedPayment = PaymentMethod.none;

  final _cardNumber = TextEditingController();
  final _cardName = TextEditingController();
  final _cardExpiry = TextEditingController();
  final _cardCvv = TextEditingController();
  final _phoneNumber = TextEditingController();

  List<CartItem> get _activeItems => widget.buyNowItems ?? _cart.items;
  double get _activeSubtotal =>
      _activeItems.fold(0, (sum, i) => sum + i.product.price * i.quantity);
  int get _activeCount =>
      _activeItems.fold(0, (sum, i) => sum + i.quantity);
  double get _shippingCost =>
      _selectedDelivery == DeliveryOption.standard ? 0 : 50;
  double get _total => _activeSubtotal + _shippingCost;

  @override
  void dispose() {
    _cardNumber.dispose();
    _cardName.dispose();
    _cardExpiry.dispose();
    _cardCvv.dispose();
    _phoneNumber.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 22),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text('checkout'.tr,
            style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDeliveryAddress(),
                  const SizedBox(height: 24),
                  _buildDeliveryOptions(),
                  const SizedBox(height: 24),
                  _buildPaymentMethod(),
                  if (_selectedPayment == PaymentMethod.card) ...[
                    const SizedBox(height: 16),
                    _buildCardForm(),
                  ],
                  if (_selectedPayment == PaymentMethod.instaPay ||
                      _selectedPayment == PaymentMethod.wallet) ...[
                    const SizedBox(height: 16),
                    _buildPhoneForm(),
                  ],
                  const SizedBox(height: 24),
                  _buildOrderSummary(),
                  const SizedBox(height: 24),
                  _buildCartItems(),
                ],
              ),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  // ─── Delivery Address ─────────────────────────────────────────

  Widget _buildDeliveryAddress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('delivery_address'.tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.textPrimary)),
            TextButton(
              onPressed: () {},
              child: Text('change'.tr,
                  style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.cardColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.borderColor),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.primaryLightColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.location_on,
                    color: AppTheme.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Home - Mohamed Ahmed',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: context.textPrimary)),
                    const SizedBox(height: 4),
                    Text('123 El Gezira St, Zamalek, Cairo, Egypt',
                        style: TextStyle(
                            fontSize: 13, color: context.textSecondary)),
                    Text('Floor 4, Apartment 12',
                        style: TextStyle(
                            fontSize: 13, color: context.textSecondary)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Delivery Options ─────────────────────────────────────────

  Widget _buildDeliveryOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('delivery_options'.tr,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.textPrimary)),
        const SizedBox(height: 10),
        DeliveryOptionTile(
          title: 'standard_delivery'.tr,
          subtitle: 'standard_delivery_sub'.tr,
          isSelected: _selectedDelivery == DeliveryOption.standard,
          onTap: () =>
              setState(() => _selectedDelivery = DeliveryOption.standard),
          trailing: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text('free'.tr,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF16A34A))),
          ),
        ),
        const SizedBox(height: 10),
        DeliveryOptionTile(
          title: 'express_delivery'.tr,
          subtitle: 'express_delivery_sub'.tr,
          isSelected: _selectedDelivery == DeliveryOption.express,
          onTap: () =>
              setState(() => _selectedDelivery = DeliveryOption.express),
          trailing: Text('EGP 50.00',
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: context.textPrimary)),
        ),
      ],
    );
  }

  // ─── Payment Method ───────────────────────────────────────────

  Widget _buildPaymentMethod() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('payment_method'.tr,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.textPrimary)),
        const SizedBox(height: 10),
        PaymentOptionTile(
          icon: Icons.credit_card,
          title: 'Credit / Debit Card',
          subtitle: 'credit_card_sub'.tr,
          isSelected: _selectedPayment == PaymentMethod.card,
          onTap: () =>
              setState(() => _selectedPayment = PaymentMethod.card),
        ),
        const SizedBox(height: 10),
        PaymentOptionTile(
          icon: Icons.send_to_mobile_outlined,
          title: 'InstaPay',
          subtitle: 'instapay_sub'.tr,
          isSelected: _selectedPayment == PaymentMethod.instaPay,
          onTap: () =>
              setState(() => _selectedPayment = PaymentMethod.instaPay),
        ),
        const SizedBox(height: 10),
        PaymentOptionTile(
          icon: Icons.account_balance_wallet_outlined,
          title: 'Digital Wallet',
          subtitle: 'wallet_sub'.tr,
          isSelected: _selectedPayment == PaymentMethod.wallet,
          onTap: () =>
              setState(() => _selectedPayment = PaymentMethod.wallet),
        ),
      ],
    );
  }

  // ─── Card Form ────────────────────────────────────────────────

  Widget _buildCardForm() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.credit_card, color: AppTheme.primary, size: 18),
            const SizedBox(width: 8),
            Text('card_details'.tr,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.textPrimary)),
          ]),
          const SizedBox(height: 14),
          _buildTextField(
              controller: _cardNumber,
              label: 'card_number'.tr,
              hint: '1234 5678 9012 3456',
              icon: Icons.credit_card,
              keyboardType: TextInputType.number,
              maxLength: 19),
          const SizedBox(height: 12),
          _buildTextField(
              controller: _cardName,
              label: 'cardholder_name'.tr,
              hint: 'Mohamed Ahmed',
              icon: Icons.person_outline),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: _buildTextField(
                  controller: _cardExpiry,
                  label: 'expiry_date'.tr,
                  hint: 'MM/YY',
                  icon: Icons.calendar_today_outlined,
                  keyboardType: TextInputType.number,
                  maxLength: 5),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                  controller: _cardCvv,
                  label: 'cvv'.tr,
                  hint: '123',
                  icon: Icons.lock_outline,
                  keyboardType: TextInputType.number,
                  maxLength: 3,
                  obscureText: true),
            ),
          ]),
        ],
      ),
    );
  }

  // ─── Phone Form ───────────────────────────────────────────────

  Widget _buildPhoneForm() {
    final isInstaPay = _selectedPayment == PaymentMethod.instaPay;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(
              isInstaPay
                  ? Icons.send_to_mobile_outlined
                  : Icons.account_balance_wallet_outlined,
              color: AppTheme.primary,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              isInstaPay ? 'instapay_details'.tr : 'wallet_details'.tr,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.textPrimary),
            ),
          ]),
          const SizedBox(height: 14),
          _buildTextField(
              controller: _phoneNumber,
              label: 'mobile_number'.tr,
              hint: '01XXXXXXXXX',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              maxLength: 11),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: context.primaryLightColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(children: [
              const Icon(Icons.info_outline,
                  color: AppTheme.primary, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isInstaPay ? 'instapay_hint'.tr : 'wallet_hint'.tr,
                  style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.primary,
                      height: 1.4),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  // ─── Order Summary ────────────────────────────────────────────

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('order_summary'.tr,
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: context.textPrimary)),
          const SizedBox(height: 14),
          _SummaryRow(
            label: '${'subtotal'.tr} ($_activeCount items)',
            value: 'EGP ${_activeSubtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: 'shipping'.tr,
            value: _selectedDelivery == DeliveryOption.standard
                ? 'free'.tr
                : 'EGP 50.00',
            valueColor: _selectedDelivery == DeliveryOption.standard
                ? AppTheme.success
                : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: context.borderColor),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('total_amount'.tr,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.textPrimary)),
              Text('EGP ${_total.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primary)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Cart Items Preview ───────────────────────────────────────

  Widget _buildCartItems() {
    if (_activeItems.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('items_in_order'.tr,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: context.textPrimary)),
        const SizedBox(height: 10),
        ..._activeItems.map((item) => CheckoutItemRow(item: item)),
      ],
    );
  }

  // ─── Bottom Bar ───────────────────────────────────────────────

  Widget _buildBottomBar() {
    final isBuyNow = widget.buyNowItems != null;
    final canProceed = _selectedPayment != PaymentMethod.none &&
        (isBuyNow || _cart.canCheckout);

    return Container(
      color: context.cardColor,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: canProceed ? _placeOrder : null,
              icon: const Icon(Icons.lock_outline, size: 20),
              label: Text(
                !isBuyNow && !_cart.canCheckout
                    ? 'awaiting_approval'.tr
                    : _selectedPayment == PaymentMethod.none
                        ? 'select_payment'.tr
                        : '${'place_order'.tr} — EGP ${_total.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                disabledBackgroundColor: const Color(0xFFBFDBFE),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.verified_user_outlined,
                  size: 14, color: context.textSecondary),
              const SizedBox(width: 4),
              Text(
                'secure_payment'.tr,
                style: TextStyle(
                    fontSize: 10,
                    color: context.textSecondary,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Place Order ──────────────────────────────────────────────

  void _placeOrder() {
    final orderItems = List<CartItem>.from(_activeItems);
    final orderPayment = switch (_selectedPayment) {
      PaymentMethod.card => 'Credit / Debit Card',
      PaymentMethod.instaPay => 'InstaPay',
      PaymentMethod.wallet => 'Digital Wallet',
      _ => '',
    };
    final orderDelivery = _selectedDelivery == DeliveryOption.standard
        ? '3-5 Business Days'
        : 'Tomorrow by 10 PM';

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrderStatusScreen(
          items: orderItems,
          subtotal: _activeSubtotal,
          shipping: _shippingCost,
          paymentMethod: orderPayment,
          deliveryEstimate: orderDelivery,
          isBuyNow: widget.buyNowItems != null,
        ),
      ),
    );
  }

  // ─── Text Field Helper ────────────────────────────────────────

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLength: maxLength,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20, color: context.textSecondary),
        filled: true,
        fillColor: context.cardColor,
        counterText: '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: context.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: context.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }
}

// ─── Summary Row ─────────────────────────────────────────────────────────────

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _SummaryRow(
      {required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: 14, color: context.textSecondary)),
        Text(value,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: valueColor ?? context.textPrimary)),
      ],
    );
  }
}