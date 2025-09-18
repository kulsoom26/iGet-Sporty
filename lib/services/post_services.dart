import 'dart:convert';
import 'package:http/src/response.dart';
import 'package:sporty_app/services/http.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/urls.dart';

class PostServices {
  static final PreferencesService prefs = PreferencesService();
  static Future<Map<String, dynamic>> addPost(
    Map<String, dynamic> body,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: Url.addPost,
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

  static Future<Map<String, dynamic>> getAllPosts() async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: Url.allPosts,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> toggleLikePost(
    String id,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.put(
        endPoint: "${Url.addPost}/$id/toggleLike",
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> commentPost(
    Map<String, dynamic> body,
    String id,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.post(
        endPoint: "${Url.addPost}/$id/comment",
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

  static Future<Map<String, dynamic>> toggleLikeOnComment(
    String id,
  ) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.put(
        endPoint: "${Url.toggleLikeOnComment}/$id",
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getSpecificPost(String id) async {
    final token = await prefs.getUserToken();
    try {
      Response response;

      response = await HttpServiceManager.get(
        endPoint: "${Url.getSpecificPost}/$id",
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
