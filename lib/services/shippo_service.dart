import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ShippoService {
  static final String _apiKey = dotenv.env['SHIPPO_API_KEY'] ?? '';
  static const String _baseUrl = 'https://api.goshippo.com';

  static final List<String> _carrierAccounts = [
    "83f97240e9214df1ba39e3b9fb6895e4", // Canada Post
    "1011f2818be6475d83bb84c79a185776", // Chronopost
    "cd55ba4f5ae4441d8c9b613b28e0f157", // Colissimo
    "ccc80f296379498d9bf67ec073346866", // CouriersPlease
    "4580ab6fa0664c8284d85b261b2dc726", // Correos
    "64e24cd727554b20a20704c2bbfb1d2c", // Deutsche Post
    "d75e7a69620b478481f86555318fc6fd", // DHL Express
    "ef6937b3be4c4a06adbbd5cc5c46efce", // DPD DE
    "ee34f61aee8942249e1cc1a4bfc5456b", // DPD UK
    "467a1de98b314df28f74f0f5dc38b82e", // Evri UK
    "6a54b01463634ffabe2a54cee51b2fdd", // LSO
    "d2646c1676f64d73859e696712332483", // USPS
    "818fc6f5b19440cb9ff01686f8611640", // Sendle

  ];

  static Future<List<dynamic>> getRates({
    required Map<String, dynamic> addressFrom,
    required Map<String, dynamic> addressTo,
    required Map<String, dynamic> parcel,
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key is missing! Check your .env file.');
    }

    final url = Uri.parse('$_baseUrl/shipments/');

    final body = {
      'address_from': addressFrom,
      'address_to': addressTo,
      'parcels': [parcel],
      'async': false,
      'carrier_accounts': _carrierAccounts, // 👈 always include all carriers
    };

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'ShippoToken $_apiKey',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data['rates'] ?? [];
    } else {
      throw Exception('Failed to fetch rates: ${response.body}');
    }
  }
}
