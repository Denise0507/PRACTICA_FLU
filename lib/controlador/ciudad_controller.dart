import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelo/ciudad.dart';
import 'api_config.dart';

class CiudadController extends ChangeNotifier {
  List<Ciudad> ciudades = [];
  String? selectedCiudad;
  String errorMessage = '';

  Future<void> loadCiudades(String idEstado) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheKey = 'ciudades_cache_$idEstado';
      final cachedCiudades = prefs.getString(cacheKey);

      if (cachedCiudades != null) {
        final List data = json.decode(cachedCiudades);
        ciudades = data.map((json) => Ciudad.fromJson(json)).toList();
        errorMessage = '';
        notifyListeners();
        return;
      }

      errorMessage = 'Cargando ciudades...';
      ciudades = [];
      selectedCiudad = null;
      notifyListeners();

      final response = await http.get(Uri.parse('$apiUrl/ciudades/$idEstado'));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        ciudades = data.map((json) => Ciudad.fromJson(json)).toList();
        await prefs.setString(cacheKey, response.body);
        errorMessage = '';
        notifyListeners();
      } else {
        errorMessage = 'Error ${response.statusCode} cargando ciudades';
        notifyListeners();
      }
    } catch (e) {
      errorMessage = "Error cargando ciudades: $e";
      notifyListeners();
    }
  }

  void onCiudadChanged(String? nuevaCiudad) {
    selectedCiudad = nuevaCiudad;
    notifyListeners();
  }

  void clear() {
    ciudades = [];
    selectedCiudad = null;
    errorMessage = '';
    notifyListeners();
  }
}
