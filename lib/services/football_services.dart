import 'dart:convert';
import 'dart:developer';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class FootballServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> lineUpFootball({
    required String gameId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.lineUpFootball}/$gameId"; 

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({}),
      );

      log("Response body (lineUpFootball): ${response.body}");
      if (response.statusCode != 200 && response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200/201 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

   static Future<Map<String, dynamic>> getLineUpFootball({
    required String matchId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.getLineUpFootball}/$matchId"; 
    try {
      final response = await HttpServiceManager.get(
        endPoint: endpoint,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (getLineUpFootball): ${response.body}");
      if (response.statusCode != 200 && response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200/201 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> startMatchFootball({
    required String matchId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.startMatchFootball}/$matchId"; 

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({}),
      );

      log("Response body (startMatchFootball): ${response.body}");
      if (response.statusCode != 200 && response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200/201 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> endMatchFootball({
    required String matchId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.endMatchFootball}/$matchId";

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({}),
      );

      log("Response body (endMatchFootball): ${response.body}");
      if (response.statusCode != 200 && response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200/201 status code: ${response.statusCode}");
      }
      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> addEventFootball({
    required String matchId,
    required Map<String, dynamic> eventDetails,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.addEventFootball}/$matchId"; 

    final body = jsonEncode({
      'eventDetails': eventDetails,
    });

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      log("Response body (addEventFootball): ${response.body}");
      if (response.statusCode != 200 && response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200/201 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }
}
