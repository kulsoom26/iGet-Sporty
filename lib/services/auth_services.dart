import 'dart:convert';
import 'dart:developer';
import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class AuthRequest {
  static final PreferencesService prefs = PreferencesService();
  static Future<Map<String, dynamic>> sendOtp(
      {required Map<String, dynamic> body}) async {
    try {
      Response response = await HttpServiceManager.post(
          endPoint: Url.sendOtp,
          body: body,
          headers: {'Content-Type': 'application/json'});
      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> verifyEmail(
      {required Map<String, dynamic> body}) async {
    try {
      Response response = await HttpServiceManager.post(
        endPoint: Url.verifyEmail,
        body: body,
      );
      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> signUp(Map<String, dynamic> body) async {
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.signUp,
        body: body,
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> login(
      {required Map<String, dynamic> body}) async {
    try {
      Response response = await HttpServiceManager.post(
        endPoint: Url.login,
        body: body,
      );
      log(response.body);
      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> forgotPassword(
      {required Map<String, dynamic> body}) async {
    try {
      Response response = await HttpServiceManager.post(
        endPoint: Url.forgotPassword,
        body: body,
      );
      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }
}
