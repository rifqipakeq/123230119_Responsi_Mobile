import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/cart_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final cartCtrl = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    child: Text(authCtrl.username.value.isNotEmpty
                        ? authCtrl.username.value[0].toUpperCase()
                        : 'U'),
                  ),
                  title: Text(authCtrl.username.value),
                )),
            const Divider(),
            Obx(() => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.favorite),
                  title: const Text('Favorite'),
                  trailing: Text('${cartCtrl.itemCount} anime'),
                )),
            const Divider(),
            const SizedBox(height: 8),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _confirmLogout(authCtrl),
                child: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(AuthController authCtrl) {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Yakin ingin keluar?',
      textConfirm: 'Keluar',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        Get.back();
        authCtrl.logout();
      },
    );
  }
}
