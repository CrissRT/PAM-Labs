import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/doctor_details.dart';

class DoctorFakeRepo {
  static Future<DoctorDetails> loadDefault() async {
    final raw = await rootBundle.loadString('assets/data/doctor_emma.json');
    return DoctorDetails.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  static Future<DoctorDetails> loadById(String id) async {
    final map = <String, String>{
      'd1': 'assets/data/doctor_ahmed.json',
      'd2': 'assets/data/doctor_emma.json',
    };
    final file = map[id] ?? 'assets/data/doctor_emma.json';
    final raw = await rootBundle.loadString(file);
    return DoctorDetails.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}
