import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_detail_controller.dart';
import '../controllers/cart_controller.dart';

class ProductDetailsScreen extends StatelessWidget {
  ProductDetailsScreen({Key? key}) : super(key: key);

  final productDetailController = Get.put(ProductDetailController());

  @override
  Widget build(BuildContext context) {
    final int productId = Get.arguments;
    productDetailController.loadProduct(productId);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() => IconButton(
                icon: Icon(
                  productDetailController.isFavorite.value
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Color(0xFFE91E63),
                ),
                onPressed: () => productDetailController.toggleFavorite(),
              )),
        ],
      ),
      body: Obx(() {
        if (productDetailController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final product = productDetailController.product.value;
        final restaurant = productDetailController.restaurant.value;

        if (product == null) {
          return Center(child: Text('Product not found'));
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Product Image
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  image: product.image != null
                      ? DecorationImage(
                          image: NetworkImage(product.image!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: product.image == null
                    ? Icon(Icons.image, size: 100, color: Colors.grey)
                    : null,
              ),
              // Product Details
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Name & Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.star, size: 16, color: Colors.orange),
                              SizedBox(width: 4),
                              Text(
                                '${product.rating}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    // Restaurant Info
                    if (restaurant != null) ...[
                      Row(
                        children: [
                          Icon(Icons.store, size: 16, color: Colors.grey),
                          SizedBox(width: 6),
                          Text(
                            restaurant.name,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                    ],
                    // Description
                    if (product.description != null) ...[
                      Text(
                        'Details',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        product.description!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                    // Quantity Selector
                    Row(
                      children: [
                        Text(
                          'Quantity',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Obx(() => Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                icon: Icon(Icons.remove, size: 18),
                                onPressed: () =>
                                    productDetailController.decrementQuantity(),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                            SizedBox(width: 12),
                            Container(
                              width: 50,
                              alignment: Alignment.center,
                              child: Text(
                                '${productDetailController.quantity.value}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Color(0xFFE91E63),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                icon: Icon(Icons.add, size: 18, color: Colors.white),
                                onPressed: () =>
                                    productDetailController.incrementQuantity(),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        )),
                    SizedBox(height: 20),
                    // Price & Order
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Price',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '\$${(product.price * productDetailController.quantity.value).toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFE91E63),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.5,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () => productDetailController.addToCart(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFE91E63),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'Order Now',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
