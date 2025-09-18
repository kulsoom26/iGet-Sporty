import 'dart:convert';
import 'dart:developer';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class GameServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> createGame({
    required Map<String, dynamic> gameDetails,
  }) async {
    final token = await prefs.getUserToken();
    final body = jsonEncode({
      'gameDetails': gameDetails,
    });

    try {
      final response = await HttpServiceManager.post(
        endPoint: Url.createGame,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      log("Response body (createGame): ${response.body}");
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

  static Future<Map<String, dynamic>> viewGames() async {
    final token = await prefs.getUserToken();
    try {
      final response = await HttpServiceManager.get(
        endPoint: Url.viewGames,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (viewGames): ${response.body}");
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

  static Future<Map<String, dynamic>> viewAllGames() async {
    final token = await prefs.getUserToken();
    try {
      final response = await HttpServiceManager.get(
        endPoint: Url.viewAllGamesPlayer,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (viewAllGames): ${response.body}");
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

  static Future<Map<String, dynamic>> viewAllMatch() async {
    final token = await prefs.getUserToken();
    try {
      final response = await HttpServiceManager.get(
        endPoint: Url.viewAllMatch,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (viewAllMatch): ${response.body}");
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

  static Future<Map<String, dynamic>> joinGame({
    required String gameId,
    required String team,
  }) async {
    final token = await prefs.getUserToken();
    final body = jsonEncode({
      'gameId': gameId,
      'team': team,
    });

    try {
      final response = await HttpServiceManager.post(
        endPoint: Url.joinGame, 
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      log("Response body (joinGame): ${response.body}");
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
