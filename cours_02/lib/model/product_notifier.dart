import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:formation_flutter/model/product_response.dart';

class ProductNotifier extends ChangeNotifier {
  Product? _product;
  String? _error;

  Product? get product => _product;
  String? get error => _error;

  ProductNotifier() {
    loadProduct();
  }

  Future<void> loadProduct() async {
    _product = null;
    _error = null;
    notifyListeners();

    try {
      final response = await Dio().get(
        'https://api.formation-flutter.fr/v2/getProduct?barcode=5000159484695',
      );

      final productResponse = ProductResponse.fromJson(response.data);

      if (productResponse.response != null) {
        _product = productResponse.response!.toProduct();
      } else {
        _error = "Produit non trouvé";
      }
    } catch (e) {
      _error = e.toString();
    }

    notifyListeners();
  }
}   