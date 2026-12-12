import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;

import '../models/api_jewelry_model.dart';

class ApiJewelryService {
  static const String apiUrl =
      'https://fakestoreapi.com/products/category/jewelery';

  Future<List<ApiJewelry>> getJewelries() async {
    try {
      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception(
          'Error del servidor: ${response.statusCode}',
        );
      }

      final data = jsonDecode(response.body);

      if (data is! List) {
        throw const FormatException(
          'La respuesta de la API no es válida.',
        );
      }

      return data.map((item) {
        return ApiJewelry.fromJson(
          item as Map<String, dynamic>,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Tiempo de conexión agotado. Intente nuevamente.',
      );
    } on http.ClientException {
      throw Exception(
        'No se pudo conectar con el servidor. '
        'Verifique su conexión a Internet.',
      );
    } on FormatException {
      throw Exception(
        'No se pudieron interpretar los datos recibidos.',
      );
    }
  }
}