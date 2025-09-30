import 'dart:convert';
import 'package:http/http.dart' as http;

String apiToken = 'b5b8df4fd20ba54a52178d2734acebc46e04ba6f';

Future<Map<String, dynamic>> fetchAirQuality(String s) async {
  try {
    var url = Uri.parse('https://api.waqi.info/feed/bangkok/?token=$apiToken');
    //  callAPI
    var response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // Map
    } else {
      throw Exception('Failed to load data');
    }
  } catch (e) {
    throw Exception('Failed to load data: $e');
  }
}