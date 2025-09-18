import 'package:sporty_app/services/shared_prefererences.dart';
import 'dart:convert';
import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/urls.dart';

class ProfileServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> updatePlayerProfile(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.patch(
        endPoint: Url.updatePlayerProfile,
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

  static Future<Map<String, dynamic>> updateOwnerProfile(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.patch(
        endPoint: Url.updateOwnerProfile,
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

  static Future<Map<String, dynamic>> viewOwnerProfile() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewOwnerProfile,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> viewPlayerProfile() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewPlayerProfile,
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
