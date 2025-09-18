import 'dart:convert';

import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';
import 'package:http/src/response.dart';

class OwnerServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> getAllRequests() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.getAllRequests,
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
