import 'dart:convert';
import 'dart:developer';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class CricketServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> lineUpCricket({
    required String gameId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.lineUpCricket}/$gameId";

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({}),
      );

      log("Response body (lineUpCricket): ${response.body}");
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

  static Future<Map<String, dynamic>> getLineUpCricket({
    required String matchId,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.getLineUpCricket}/$matchId"; 

    try {
      final response = await HttpServiceManager.get(
        endPoint: endpoint,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (getLineUpCricket): ${response.body}");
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

  static Future<Map<String, dynamic>> startMatch({
    required String matchId,
    required Map<String, dynamic> matchData,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.startMatch}/$matchId"; 

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(matchData),
      );

      log("Response body (startMatch): ${response.body}");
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

   static Future<Map<String, dynamic>> startOver(Map<String, dynamic> overData) async {
    final token = await prefs.getUserToken();
    try {
      final response = await HttpServiceManager.post(
        endPoint: Url.startOver, 
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(overData),
      );

      log("Response body (startOver): ${response.body}");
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

  static Future<Map<String, dynamic>> updateBall({
    required String overId,
    required Map<String, dynamic> ballData,
  }) async {
    final token = await prefs.getUserToken();
    final endpoint = "${Url.updateBall}/$overId"; 

    try {
      final response = await HttpServiceManager.post(
        endPoint: endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(ballData),
      );

      log("Response body (updateBall): ${response.body}");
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
