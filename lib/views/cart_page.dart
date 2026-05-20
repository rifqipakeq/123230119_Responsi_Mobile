import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../models/cart_item_model.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: Obx(() {
        if (cartCtrl.cartItems.isEmpty) {
          return const Center(child: Text('Favorite masih kosong'));
        }

        return ListView.builder(
          itemCount: cartCtrl.cartItems.length,
          itemBuilder: (_, index) {
            final CartItem item = cartCtrl.cartItems[index];
            return ListTile(
              leading: item.productThumbnail.isNotEmpty
                  ? Image.network(
                      item.productThumbnail,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.broken_image),
                    )
                  : const Icon(Icons.movie),
              title: Text(
                item.productTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => cartCtrl.removeFromCart(item.key),
              ),
            );
          },
        );
      }),
    );
  }
}
