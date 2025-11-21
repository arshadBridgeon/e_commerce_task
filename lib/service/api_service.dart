import 'package:dio/dio.dart';
import '../model/product_model.dart';

class ProductService {
  Dio dio = Dio();

  Future<List<ProductModel>> fetchProducts() async {
    try {
      Response response = await dio.get('https://dummyjson.com/products');

      if (response.statusCode == 200) {
        final data = response.data['products'];
        return (data as List).map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }
}
