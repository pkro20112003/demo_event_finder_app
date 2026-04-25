import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test/model/event.dart';

class ApiService {
  static const String url = "https://eventfinderapi.free.beeceptor.com/events";

  static Future<List<Event>> fetchEvents() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Event.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load events");
    }
  }
}
