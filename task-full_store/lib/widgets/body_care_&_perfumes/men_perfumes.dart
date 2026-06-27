/*import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_project/models/product_modle.dart';
import 'package:my_project/views/routes/app_routes.dart';
import '../../../controllers/product_controller.dart';


class ProductCard extends StatelessWidget {
  final Product product;

  ProductCard({super.key, required this.product});

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.details, arguments: product);
      },
      child: Card(
        color: Colors.white,
        elevation: 3,
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            children: [
              ///  الجزء بتاع النص
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

                    Row(
                      children: [
                        Text("${product.rating}"),
                        SizedBox(width: 4),
                        Icon(Icons.star, color: Colors.amber, size: 16),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "${product.price} ج.م",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF2196F3),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    ///  زرار السلة
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(0xFF2196F3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(Icons.shopping_cart,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          controller.addToCart(product);
                          Get.toNamed(Routes.cart);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 10),

              ///  الصورة + القلب
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      product.image,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
              

                  ///  القلب
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Obx(() => GestureDetector(
                      onTap: () {
                        controller.toggleFavorite(product);
                      },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              product.isFavorite.value
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                              size: 16,
                            ),
                          )
                        )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/