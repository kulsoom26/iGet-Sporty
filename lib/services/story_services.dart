import 'dart:convert';
import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class StoryServices {
  static final PreferencesService prefs = PreferencesService();
  static Future<Map<String, dynamic>> addStory(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.addStory,
        body: body,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> viewAllStories() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewAllStories,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }
}
