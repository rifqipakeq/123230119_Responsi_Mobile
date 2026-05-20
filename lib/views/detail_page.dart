import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';
import '../controllers/cart_controller.dart';
import '../models/product_model.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late final Product _product;
  late final CartController _cartCtrl;

  @override
  void initState() {
    super.initState();
    _product = Get.arguments as Product;
    Get.find<DetailController>().initProduct(_product);
    _cartCtrl = Get.find<CartController>();
  }

  void _addToWatchlist() {
    _cartCtrl.addToCart(_product, 1);
    Get.snackbar(
      'Berhasil',
      '${_product.title} ditambahkan ke Favorite',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_product.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster
            Center(
              child: _product.thumbnail.isNotEmpty
                  ? Image.network(
                      _product.thumbnail,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.broken_image, size: 80),
                      loadingBuilder: (_, child, progress) =>
                          progress == null
                              ? child
                              : const SizedBox(
                                  height: 200,
                                  child: Center(
                                      child: CircularProgressIndicator())),
                    )
                  : const Icon(Icons.movie, size: 80),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              _product.title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Info table
            Table(
              columnWidths: const {
                0: IntrinsicColumnWidth(),
                1: FlexColumnWidth(),
              },
              children: [
                // _row('Tipe', _product.subtype),
                _row('Rating', '${_product.rating.toStringAsFixed(1)} / 100'),
                _row('Episode', '${_product.episodeCount} eps'),
                // _row('Durasi', '${_product.episodeLength} menit/ep'),
                // _row('Status',
                    // _product.status == 'finished' ? 'Selesai' : 'Sedang Tayang'),
                _row('Rating Usia',
                    _product.ageRating.isNotEmpty ? _product.ageRating : '-'),
                // _row('Mulai', _product.startDate),
                // _row('Selesai',
                    // _product.endDate.isNotEmpty ? _product.endDate : '-'),
                // _row('Popularitas', '#${_product.popularityRank}'),
                // _row('Pengguna', _formatCount(_product.userCount)),
              ],
            ),
            const SizedBox(height: 16),

            // Synopsis
            const Text('Sinopsis',
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(
              _product.description.isNotEmpty
                  ? _product.description
                  : 'Tidak ada sinopsis.',
              style: const TextStyle(fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 20),

            // Button
            SizedBox(
              width: double.infinity,
              child: Obx(() {
                final inWatchlist = _cartCtrl.cartItems
                    .any((item) => item.productId == _product.id);
                return ElevatedButton(
                  onPressed: inWatchlist ? null : _addToWatchlist,
                  child: Text(inWatchlist
                      ? 'Sudah di Favorite'
                      : 'Tambah ke Favorite'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  TableRow _row(String label, String value) => TableRow(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text('$label : ',
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(value),
          ),
        ],
      );

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}
