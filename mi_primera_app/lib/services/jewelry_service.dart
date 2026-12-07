import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/jewelry_response.dart';

class JewelryService {
  Future<List<Jewelry>> getJewelries() async {
    final String response = await rootBundle.loadString('assets/data/jewelry.json');
    final data = json.decode(response);
    return JewelryResponse.fromJson(data).jewelries;
  }
}