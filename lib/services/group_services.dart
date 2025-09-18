import 'dart:convert';

import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class GroupServices {
  static final PreferencesService prefs = PreferencesService();
  static Future<Map<String, dynamic>> createGroup(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.createGroup,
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

  static Future<Map<String, dynamic>> viewMyGroups() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewMyGroups,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> viewChats(String id) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: "${Url.viewChats}/$id",
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> sendMessage(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.sendMessage,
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
}
