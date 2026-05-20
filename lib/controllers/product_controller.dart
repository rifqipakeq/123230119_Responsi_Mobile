import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductController extends GetxController {
  final ProductService _service = ProductService();

  final RxList<Product> products = <Product>[].obs;
  final RxList<Product> filteredProducts = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    ever(searchQuery, _filterProducts);
  }

  void _filterProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.assignAll(products);
    } else {
      filteredProducts.assignAll(
        products.where((p) =>
            p.title.toLowerCase().contains(query.toLowerCase()) ||
            p.subtype.toLowerCase().contains(query.toLowerCase()) ||
            p.status.toLowerCase().contains(query.toLowerCase())),
      );
    }
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _service.getProducts(limit: 20);
      products.assignAll(result);
      filteredProducts.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Gagal memuat anime';
    } finally {
      isLoading.value = false;
    }
  }

  void search(String query) {
    searchQuery.value = query;
    if (query.isNotEmpty) {
      _searchFromApi(query);
    } else {
      filteredProducts.assignAll(products);
    }
  }

  Future<void> _searchFromApi(String query) async {
    isLoading.value = true;
    try {
      final result = await _service.searchProducts(query);
      filteredProducts.assignAll(result);
    } catch (_) {
      _filterProducts(query);
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    searchQuery.value = '';
    filteredProducts.assignAll(products);
  }
}
