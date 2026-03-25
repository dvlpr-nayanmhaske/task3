import 'package:dio/dio.dart';
import 'package:ecom/core/network/api_client.dart';

import 'package:get/instance_manager.dart';

class ProductsRepository {
  final ApiClient apiClient = Get.find<ApiClient>();

  Future<List<dynamic>> getProducts() async {
    try {
      final Response response = await apiClient.dio.get("/products");

      return response.data['products'];
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception("Something went wrong");
    }
  }
}
