import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/home_data.dart';

class HomeFakeRepo {
  static Future<HomeData> load() async {
    final raw = await rootBundle.loadString('assets/data/home.json');
    final Map<String, dynamic> json = jsonDecode(raw);
    return HomeData.fromJson(json);
  }
}

