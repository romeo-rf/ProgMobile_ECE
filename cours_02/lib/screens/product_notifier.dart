import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:formation_flutter/model/product_api.dart';

class ProductNotifier extends ChangeNotifier {
  Product? _product;

  Product? get product => _product;

  ProductNotifier() {
    loadProduct();
  }

  Future<void> loadProduct() async {
    const String barcode = '5000159484695';
    final dio = Dio();

    try {
      final response = await dio.get(
        'https://api.formation-flutter.fr/v2/getProduct',
        queryParameters: {'barcode': barcode},
        options: Options(responseType: ResponseType.plain),
      );

      final Map<String, dynamic> json = jsonDecode(response.data);
      final apiResponse = ProductAPIEntity.fromJson(json);

      if (apiResponse.response != null) {
        _product = apiResponse.response!.toProduct();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading product: $e');
    }
  }
}
