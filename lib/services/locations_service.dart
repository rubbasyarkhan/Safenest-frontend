import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LocationService {
  /// Gets fresh, high-accuracy current location
  static Future<Position> getCurrentLocation() async {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    // Request permissions if not already granted
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    // Get fresh location
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
      forceAndroidLocationManager: true, // Optional but helps on some devices
    );
  }

  /// Converts coordinates into Google Maps link
  static String generateMapLink(double latitude, double longitude) {
    return 'https://maps.google.com/?q=$latitude,$longitude';
  }

  /// Send location to your backend (adjust URL and body as needed)
  static Future<void> sendLocationToBackend(String userId, Position position) async {
    final mapLink = generateMapLink(position.latitude, position.longitude);
    final url = Uri.parse('http://localhost:5000/api/location/update'); // ✅ Update this

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'userId': userId,
        'latitude': position.latitude,
        'longitude': position.longitude,
        'mapLink': mapLink,
      }),
    );

    if (response.statusCode == 200) {
      debugPrint("Location sent successfully: ${response.body}");
    } else {
      debugPrint("Failed to send location: ${response.statusCode} ${response.body}");
      throw Exception('Failed to update location');
    }
  }
}
