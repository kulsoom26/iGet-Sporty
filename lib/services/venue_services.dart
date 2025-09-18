import 'dart:convert';
import 'dart:developer';
import 'package:http/src/response.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class VenueServices {
  static final PreferencesService prefs = PreferencesService();

  static Future<Map<String, dynamic>> addVenue(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.addVenue,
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

  static Future<Map<String, dynamic>> updateVenue(
    Map<String, dynamic> body,
    String id,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.patch(
        endPoint: "${Url.editVenue}/$id",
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

  static Future<Map<String, dynamic>> deleteVenue(
    String id,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.delete(
        endPoint: "${Url.deleteVenue}/$id",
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

  static Future<Map<String, dynamic>> viewAllVenues() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewAllVenues,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> viewAllGames() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewAllGames,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> viewAllVenuesPlayer() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.viewAllVenuesPlayer,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> toggleSavedVenue(String venueId) async {
    final token = await prefs.getUserToken();
    try {
      Response response = await HttpServiceManager.put(
        endPoint: "${Url.saveVenue}/$venueId",
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {},
      );

      log("Response body: ${response.body}");

      if (response.statusCode != 200) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getSavedVenues() async {
    final token = await prefs.getUserToken();
    try {
      Response response = await HttpServiceManager.get(
        endPoint: Url.getSavedVenue,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (getSavedVenues): ${response.body}");

      if (response.statusCode != 200) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-200 status code: ${response.statusCode}");
      }

      final Map<String, dynamic> resBody = jsonDecode(response.body);
      return resBody;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> createRequest({
    required String venueId,
    required String date,
    required String timeFrom,
    required String timeTo,
  }) async {
    final token = await prefs.getUserToken();
    try {
      final String url = "${Url.createRequest}/$venueId";

      final Response response = await HttpServiceManager.post(
        endPoint: url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "date": date,
          "timeFrom": timeFrom,
          "timeTo": timeTo,
        },
      );

      if (response.statusCode != 201) {
        log("Error: status code ${response.statusCode}");
        throw Exception("Non-201 status code: ${response.statusCode}");
      }

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> addReview({
    required int stars,
    required String description,
    required String venueId,
  }) async {
    final token = await prefs.getUserToken();
    final body = jsonEncode({
      'stars': stars,
      'description': description,
      'venueId': venueId,
    });

    try {
      final response = await HttpServiceManager.post(
        endPoint: Url.addReview,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      log("Response body (addReview): ${response.body}");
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
