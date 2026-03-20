import 'dart:convert';
import 'package:http/http.dart' as http;

class GeolocationService {


  static Future<Map<String, dynamic>> getLatLng(String address) async {
    final response = await http.get(Uri.parse('https://maps.googleapis.com/maps/api/geocode/json?address=$address&key=AIzaSyAbVvv90lKLtjhXxi2ehtmGjX35w7yrwGQ'));

    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      if (result['results'].isNotEmpty) {
        return result['results'][0]['geometry']['location'];
      }
    }
    return {'lat': 0.0, 'lng': 0.0};
  }

  static double calculateDistance(double startLat, double startLng, double endLat, double endLng) {
    // Uma função simples para calcular a distância entre dois pontos.
    // Para cálculos mais precisos sobre a superfície da Terra, considere usar a fórmula Haversine ou a biblioteca geolocator.
    return ((endLat - startLat).abs() + (endLng - startLng).abs()) * 111.32; // Aproximadamente em quilômetros
  }

  
}
