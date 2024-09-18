import 'dart:convert';

import 'package:gelther/models/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  String baseUrl = 'http://127.0.0.1:8000/api'; //local artisan serve

  Future<List<ProductModel>> getProduct() async {
    var url = '$baseUrl/products';
    var header = {'Content-Type': 'application/json'};
    var response = await http.get(Uri.parse(url), headers: header);

    print(response.body);

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body)['data']['data'];
      List<ProductModel> products = [];

      for (var element in data) {
        products.add(ProductModel.fromJson(element));
      }
      return products;
    } else {
      throw Exception('Fail to fetch product');
    }
  }
}
