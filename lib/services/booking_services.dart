import 'dart:convert';
import 'dart:developer';
import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class BookingServices {
  static final PreferencesService prefs = PreferencesService();

 static Future<Map<String, dynamic>> viewBookingHistory() async {
    final token = await prefs.getUserToken();
    try {
      Response response = await HttpServiceManager.get(
        endPoint: Url.getBookingHistory, 
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (viewBookingHistory): ${response.body}");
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

  static Future<Map<String, dynamic>> viewBookings() async {
    final token = await prefs.getUserToken();
    try {
      final response = await HttpServiceManager.get(
        endPoint: Url.viewBookings,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      log("Response body (viewBookings): ${response.body}");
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
