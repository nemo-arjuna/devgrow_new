import 'package:flutter/foundation.dart';
import '../models/learning_material.dart';
import '../services/database_service.dart';

class BookmarkProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  
  List<LearningMaterial> _bookmarkedMaterials = [];
  bool _isLoading = false;

  // Getters
  List<LearningMaterial> get bookmarks => _bookmarkedMaterials;
  bool get isLoading => _isLoading;
  int get count => _bookmarkedMaterials.length;

  // Load bookmarked materials
  Future<void> loadBookmarks() async {
    _isLoading = true;
    notifyListeners();

    try {
      _bookmarkedMaterials = await _dbService.getBookmarkedMaterials();
    } catch (error) {
      if (kDebugMode) {
        print('Error loading bookmarks: $error');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Check if material is bookmarked
  bool isBookmarked(int materialId) {
    return _bookmarkedMaterials.any((material) => material.id == materialId);
  }

  // Refresh bookmarks
  Future<void> refresh() async {
    await loadBookmarks();
  }

  // Clear all bookmarks
  Future<void> clearAll() async {
    _isLoading = true;
    notifyListeners();

    try {
      for (final material in _bookmarkedMaterials) {
        await _dbService.toggleBookmark(material.id!, false);
      }
      _bookmarkedMaterials.clear();
    } catch (error) {
      if (kDebugMode) {
        print('Error clearing bookmarks: $error');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}