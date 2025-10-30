import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/home_data.dart';

/// Repository pentru încărcarea asincronă a datelor din fișiere JSON
class HomeRepository {
  /// Încarcă datele home din fișierul JSON
  /// Simulează o întârziere pentru a demonstra programarea asincronă
  Future<HomeData> loadHomeData() async {
    try {
      // Simulăm o întârziere de rețea pentru a demonstra programarea asincronă
      await Future.delayed(const Duration(seconds: 1));
      
      // Încărcăm conținutul fișierului JSON din assets
      final String jsonString = await rootBundle.loadString('assets/data/home.json');
      
      // Parsăm JSON-ul
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      
      // Convertim în model
      return HomeData.fromJson(jsonData);
    } catch (e) {
      throw Exception('Eroare la încărcarea datelor: $e');
    }
  }
  
  /// Încarcă datele unui doctor specific
  Future<Map<String, dynamic>> loadDoctorDetails(String doctorId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Determinăm fișierul în funcție de ID
      String fileName;
      if (doctorId.toLowerCase().contains('ahmed')) {
        fileName = 'assets/data/doctor_ahmed.json';
      } else if (doctorId.toLowerCase().contains('emma')) {
        fileName = 'assets/data/doctor_emma.json';
      } else {
        fileName = 'assets/data/doctor_ahmed.json'; // fallback
      }
      
      final String jsonString = await rootBundle.loadString(fileName);
      return json.decode(jsonString);
    } catch (e) {
      throw Exception('Eroare la încărcarea detaliilor doctorului: $e');
    }
  }
}
