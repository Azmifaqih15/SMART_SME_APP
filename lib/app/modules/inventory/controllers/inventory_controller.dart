import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class InventoryController extends GetxController {
  var selectedCategory = "All Items".obs;

  // Kategori fokus ke variasi Fit
  var categories = [
    "All Items",
    "Oversize",
    "Boxy Fit",
    "Regular Fit",
    "Fitted"
  ];

  // Data Produk khusus T-Shirt (in-memory, untuk demo CRUD)
  var products = [
    {
      "name": "Heavyweight Oversize Tee",
      "category": "OVERSIZE",
      "qty": 25,
      "status": "NORMAL",
      "image":
          "https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?q=80&w=500"
    },
    {
      "name": "Streetwear Boxy Tee",
      "category": "BOXY FIT",
      "qty": 5,
      "status": "CRITICAL",
      "image":
          "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?q=80&w=500"
    },
    {
      "name": "Essential Regular Fit",
      "category": "REGULAR FIT",
      "qty": 12,
      "status": "WARNING",
      "image":
          "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?q=80&w=500"
    },
    {
      "name": "Athletic Fitted Tee",
      "category": "FITTED",
      "qty": 0,
      "status": "DEAD STOCK",
      "image":
          "https://images.unsplash.com/photo-1618354691373-d851c5c3a990?q=80&w=500"
    },
  ].obs;

  /// Helper untuk kebutuhan UI CRUD
  String statusLabel(String? raw) {
    switch (raw) {
      case 'NORMAL':
        return 'Normal';
      case 'WARNING':
        return 'Warning';
      case 'CRITICAL':
        return 'Critical';
      case 'DEAD STOCK':
        return 'Dead Stock';
      default:
        return raw ?? '';
    }
  }

  /// Create
  void createProduct({
    required String name,
    required String category,
    required int qty,
    required String status,
    String? image,
  }) {
    products.add({
      "name": name,
      "category": category,
      "qty": qty,
      "status": status,
      "image": image?.trim().isNotEmpty == true
          ? image!.trim()
          : "https://images.unsplash.com/photo-1520975958225-61b2f8c6c6b4?q=80&w=500",
    });
  }

  /// Update (berdasarkan index di list)
  void updateProduct(
    int index, {
    required String name,
    required String category,
    required int qty,
    required String status,
    String? image,
  }) {
    if (index < 0 || index >= products.length) return;
    products[index] = {
      "name": name,
      "category": category,
      "qty": qty,
      "status": status,
      "image": (image?.trim().isNotEmpty == true)
          ? image!.trim()
          : (products[index]['image'] ??
              "https://images.unsplash.com/photo-1520975958225-61b2f8c6c6b4?q=80&w=500"),
    };
    // trigger update untuk RxList
    products.refresh();
  }

  /// Delete
  void deleteProduct(int index) {
    if (index < 0 || index >= products.length) return;
    products.removeAt(index);
  }

  void changePage(int index) {
    switch (index) {
      case 0:
        Get.offAllNamed(Routes.DASHBOARD);
        break;
      case 1:
        break; // Stay here
      case 2:
        Get.toNamed(Routes.SCAN);
        break;
      case 3:
        Get.offAllNamed(Routes.MARKET);
        break;
      case 4:
        Get.offAllNamed(Routes.PROFILE);
        break;
    }
  }
}
