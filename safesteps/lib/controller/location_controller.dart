import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:safesteps/model/location_model.dart';

class LocationController {
  final String apiUrl = "http://64.227.156.172:8000/api/location";

  Future<Location?> fetchLocation() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return Location.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      print("Error fetching location: $e");
    }
    return null;
  }
}

