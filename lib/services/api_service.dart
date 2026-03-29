import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const int timeoutDuration = 30; // Increased timeout for web

  // GET - Fetch all posts
  static Future<List<Post>> fetchPosts() async {
    try {
      print('Fetching posts from API...'); // Debug log
      
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(Duration(seconds: timeoutDuration));

      print('Response status: ${response.statusCode}'); // Debug log

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        print('Fetched ${data.length} posts'); // Debug log
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts. Status code: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check your internet connection.');
    } catch (e) {
      print('Error: $e'); // Debug log
      throw Exception('Network error: $e');
    }
  }

  // POST - Create new post
  static Future<Post> createPost(Post post) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(post.toJson()),
          )
          .timeout(Duration(seconds: timeoutDuration));

      if (response.statusCode == 201) {
        return Post.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to create post. Status code: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check your internet connection.');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // PUT - Update existing post
  static Future<Post> updatePost(int id, Post post) async {
    try {
      final response = await http
          .put(
            Uri.parse('$baseUrl/posts/$id'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(post.toJson()),
          )
          .timeout(Duration(seconds: timeoutDuration));

      if (response.statusCode == 200) {
        return Post.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to update post. Status code: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check your internet connection.');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // DELETE - Remove post
  static Future<bool> deletePost(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/posts/$id'))
          .timeout(Duration(seconds: timeoutDuration));

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Failed to delete post. Status code: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check your internet connection.');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}