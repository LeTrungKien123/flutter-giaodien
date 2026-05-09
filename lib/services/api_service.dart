import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Nếu chạy Android Emulator dùng 10.0.2.2, nếu chạy iOS Simulator hoặc desktop thì có thể đổi về localhost.
  static const String baseUrl = 'http://localhost:3000/api';

  static Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String role,
  }) async {
    final Uri url = Uri.parse('$baseUrl/register');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'role': role,
      }),
    );

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final Uri url = Uri.parse('$baseUrl/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> sendOffer({
    required String senderEmail,
    required double fee,
    required String offer,
    String? tripTitle,
    String? tripLocation,
  }) async {
    final Uri url = Uri.parse('$baseUrl/send-offer');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'senderEmail': senderEmail,
        'fee': fee,
        'offer': offer,
        'tripTitle': tripTitle,
        'tripLocation': tripLocation,
      }),
    );

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> getOffers({String? senderEmail}) async {
    final Uri url = Uri.parse(
      '$baseUrl/offers'
      '${senderEmail != null ? '?senderEmail=${Uri.encodeComponent(senderEmail)}' : ''}',
    );
    final response = await http.get(url);
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> searchTrips({
    String? query,
    String? location,
  }) async {
    String url = '$baseUrl/search-trips?';
    if (location != null && location.isNotEmpty) {
      url += 'location=${Uri.encodeComponent(location)}&';
    }
    if (query != null && query.isNotEmpty) {
      url += 'q=${Uri.encodeComponent(query)}&';
    }
    final response = await http.get(Uri.parse(url));
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> searchGuides({
    String? query,
    String? location,
  }) async {
    String url = '$baseUrl/search-guides?';
    if (location != null && location.isNotEmpty) {
      url += 'location=${Uri.encodeComponent(location)}&';
    }
    if (query != null && query.isNotEmpty) {
      url += 'q=${Uri.encodeComponent(query)}&';
    }
    final response = await http.get(Uri.parse(url));
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> getProfile(int userId) async {
    final Uri url = Uri.parse('$baseUrl/profile/$userId');
    final response = await http.get(url);
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> updateProfile({
    required int userId,
    required String token,
    String? firstName,
    String? lastName,
    String? bio,
    String? phone,
    String? avatarUrl,
  }) async {
    final Uri url = Uri.parse('$baseUrl/profile/$userId');
    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        if (firstName != null) 'firstName': firstName,
        if (lastName != null) 'lastName': lastName,
        if (bio != null) 'bio': bio,
        if (phone != null) 'phone': phone,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
      }),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
