import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc_api_fetch/features/posts/models/post_model.dart';
import 'package:http/http.dart' as http;

class PostRepo {
  static Future<List<PostModel>> fetchPosts() async {
    try {
      final res = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (res.statusCode == 200) {
        final result = jsonDecode(res.body) as List;

        List<PostModel> posts = result
            .map((json) => PostModel.fromMap(json as Map<String, dynamic>))
            .toList();

        return posts;
      } else {
        throw Exception('Server error: ${res.statusCode}');
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
