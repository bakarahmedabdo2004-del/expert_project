import 'package:flutter/material.dart';
import 'package:app_links_edited/theme/theme_ext.dart';
import 'package:get/get.dart';
import '../../models/pharmacy/pharmacy_products.dart';
import '../../models/cart/cart_product.dart';
import '../../controllers/cart_controller.dart';
import '../cart/cart_screen.dart';
import 'upload_prescription.dart';
import '../../data/home/home_pharmacy.dart';
import '../../models/product_details/product_details.dart';
import '../product_details/product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MedicineCategory _selectedCategory = MedicineCategory.all;
  final CartController _cart = Get.find<CartController>();

  List<Medicine> get _filtered {
    switch (_selectedCategory) {
      case MedicineCategory.otc:
        return medicines.where((m) => m.tag == 'OTC').toList();
      case MedicineCategory.prescription:
        return medicines.where((m) => m.requiresPrescription).toList();
      case MedicineCategory.painRelief:
        return medicines
            .where((m) =>
                m.tag == 'OTC' &&
                (m.name.contains('Brufen') || m.name.contains('Voltaren')))
            .toList();
      case MedicineCategory.vitamins:
        return medicines.where((m) => m.tag == 'Vitamins').toList();
      case MedicineCategory.all:
        return medicines;
    }
  }

  CartProduct _toCartProduct(Medicine medicine) {
    return CartProduct(
      id: medicine.id,
      name: medicine.name,
      subtitle: medicine.subtitle,
      price: medicine.price,
      imageAsset: medicine.image,
      category: ProductCategory.pharmacy,
      imagePlaceholder: medicine.imagePlaceholder,
      requiresPrescription: medicine.requiresPrescription,
    );
  }

  void _handleAdd(Medicine medicine) {
    final product = _toCartProduct(medicine);

    if (medicine.requiresPrescription) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => UploadPrescriptionScreen(
            medicine: medicine,
            onUpload: (path) {
              _cart.addItem(product, prescriptionPath: path);
              _snack(
                'prescription_uploaded'.tr,
                const Color(0xFFF57C00),
              );
            },
          ),
        ),
      );
    } else {
      _cart.addItem(product);
      _snack('${medicine.name} ${'added_to_cart'.tr} ✓', Colors.green);
    }
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(color: Colors.white)),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    /*print('>>> isDark: ${context.isDark}');*/
    return Scaffold(
      backgroundColor: context.bgColor,
      appBar: AppBar(
        backgroundColor: context.cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'medicines_prescriptions'.tr,
          style: TextStyle(
            color: context.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Obx(() => Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_cart_outlined,
                        color: context.textPrimary),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    ),
                  ),
                  if (_cart.totalCount > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1565C0),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${_cart.totalCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              )),
        ],
      ),
      body: Column(
        children: [
          // ── Search bar ──────────────────────────────────────────
          Container(
            color: context.cardColor,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'search_pharmacy'.tr,
                hintStyle:
                    TextStyle(color: context.textSecondary, fontSize: 14),
                prefixIcon:
                    Icon(Icons.search, color: context.textSecondary, size: 20),
                filled: true,
                fillColor: context.isDark
                    ? const Color(0xFF334155)
                    : const Color(0xFFF2F3F7),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),

          // ── Category chips ──────────────────────────────────────
          Container(
            color: context.cardColor,
            padding: const EdgeInsets.only(bottom: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _chip('filter_all'.tr, MedicineCategory.all),
                  _chip('filter_otc'.tr, MedicineCategory.otc),
                  _chip('filter_prescription'.tr, MedicineCategory.prescription),
                  _chip('filter_pain_relief'.tr, MedicineCategory.painRelief),
                  _chip('filter_vitamins'.tr, MedicineCategory.vitamins),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Product list ────────────────────────────────────────
          Expanded(
            child: ListView.separated(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final medicine = _filtered[i];
                final cartProduct = _toCartProduct(medicine);
                return Obx(() => MedicineCard(
                      medicine: medicine,
                      inCart: _cart.containsProduct(medicine.id),
                      onAdd: () => _handleAdd(medicine),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(
                            product: ProductDetails(
                              id: 'medicine_${medicine.id}',
                              name: medicine.name,
                              description: medicine.subtitle,
                              price: medicine.price,
                              imageAsset: medicine.image,
                              imagePlaceholder: medicine.imagePlaceholder,
                              placeholderColor: medicine.imageColor,
                              cartProduct: cartProduct,
                              requiresPrescription:
                                  medicine.requiresPrescription,
                              tag: medicine.tag,
                              tags: medicine.tags,
                              features: medicine.features,
                              specifications: medicine.specifications,
                              safetyNotes: medicine.safetyNotes,
                              suitabilityNote: medicine.suitabilityNote,
                            ),
                          ),
                        ),
                      ),
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, MedicineCategory cat) {
    final selected = _selectedCategory == cat;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _selectedCategory = cat),
        selectedColor: const Color(0xFF1565C0),
        color: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.selected)) {
      return const Color(0xFF1565C0);
    }
    return context.cardColor;
  }),
        labelStyle: TextStyle(
          color: selected ? Colors.white : context.textPrimary,
          fontSize: 13,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
        side: BorderSide(
          color: selected ? const Color(0xFF1565C0) : context.borderColor,
        ),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        showCheckmark: false,
      ),
    );
  }
}

// ─── MedicineCard ─────────────────────────────────────────────────────────────

class MedicineCard extends StatefulWidget {
  final Medicine medicine;
  final bool inCart;
  final VoidCallback onAdd;
  final VoidCallback? onTap;

  const MedicineCard({
    super.key,
    required this.medicine,
    required this.inCart,
    required this.onAdd,
    this.onTap,
  });

  @override
  State<MedicineCard> createState() => _MedicineCardState();
}

class _MedicineCardState extends State<MedicineCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.0,
      upperBound: 0.03,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.borderColor),
            boxShadow: context.isDark
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
          ),
          child: Row(
            children: [
              // ─── Image / Placeholder ────────────────────────────
              Hero(
                tag: 'medicine_${widget.medicine.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: widget.medicine.image != null
                      ? Image.asset(
                          widget.medicine.image!,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _buildPlaceholder(),
                        )
                      : _buildPlaceholder(),
                ),
              ),
              const SizedBox(width: 12),

              // ─── Content ────────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.medicine.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: context.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.medicine.subtitle,
                      style: TextStyle(
                          fontSize: 12, color: context.textSecondary),
                    ),
                    const SizedBox(height: 6),

                    // ─── Tag badge ──────────────────────────────
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: widget.medicine.requiresPrescription
                        ? (context.isDark
                            ? const Color(0xFF3E2A00)
                            : const Color(0xFFFFF3E0))
                        : context.primaryLightColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.medicine.requiresPrescription) ...[
                            const Icon(Icons.medical_services_outlined,
                                size: 11, color: Color(0xFFF57C00)),
                            const SizedBox(width: 3),
                          ],
                          Text(
                            widget.medicine.requiresPrescription
                                ? 'prescription_required'.tr
                                : widget.medicine.tag,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: widget.medicine.requiresPrescription
                                  ? const Color(0xFFF57C00)
                                  : const Color(0xFF1565C0),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),

                    // ─── Price + Add button ──────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    '${widget.medicine.price.toStringAsFixed(2)} ',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1565C0),
                                ),
                              ),
                              const TextSpan(
                                text: 'EGP',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF1565C0),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: widget.onAdd,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1565C0),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            elevation: 0,
                          ),
                          child: Text(
                            'add_to_cart'.tr,
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 72,
      height: 72,
      color: widget.medicine.imageColor,
      child: Center(
        child: Text(
          widget.medicine.imagePlaceholder,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: context.textSecondary,
          ),
        ),
      ),
    );
  }
}