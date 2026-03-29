import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';

// Using ChangeNotifier as shown in notes
class PostProvider extends ChangeNotifier {
  List<Post> _posts = [];
  bool _isLoading = false;
  String? _error;
  bool _isOperationInProgress = false;

  // Getters (from notes - using getters)
  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isOperationInProgress => _isOperationInProgress;

  // Fetch all posts (from notes - API call with Provider)
  Future<void> fetchPosts() async {
    _isLoading = true;
    _error = null;
    notifyListeners(); // Notify UI about state change (from notes)

    try {
      _posts = await ApiService.fetchPosts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners(); // Notify UI again after loading
    }
  }

  // Create new post
  Future<bool> createPost(Post post) async {
    _isOperationInProgress = true;
    _error = null;
    notifyListeners();

    try {
      final newPost = await ApiService.createPost(post);
      _posts.insert(0, newPost); // Add to beginning of list
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isOperationInProgress = false;
      notifyListeners();
    }
  }

  // Update existing post
  Future<bool> updatePost(int id, Post post) async {
    _isOperationInProgress = true;
    _error = null;
    notifyListeners();

    try {
      final updatedPost = await ApiService.updatePost(id, post);
      final index = _posts.indexWhere((p) => p.id == id);
      if (index != -1) {
        _posts[index] = updatedPost;
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isOperationInProgress = false;
      notifyListeners();
    }
  }

  // Delete post
  Future<bool> deletePost(int id) async {
    _isOperationInProgress = true;
    _error = null;
    notifyListeners();

    try {
      final success = await ApiService.deletePost(id);
      if (success) {
        _posts.removeWhere((post) => post.id == id);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isOperationInProgress = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _error = null;
    notifyListeners();
  }
}