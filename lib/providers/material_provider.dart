import 'package:flutter/foundation.dart';
import '../models/learning_material.dart';
import '../services/database_service.dart';

class MaterialProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  
  List<LearningMaterial> _allMaterials = [];
  List<LearningMaterial> _filteredMaterials = [];
  String _currentCategory = 'all';
  String _searchQuery = '';
  bool _isLoading = false;

  // Getters
  List<LearningMaterial> get materials => _filteredMaterials;
  String get currentCategory => _currentCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  // Initialize and load data
  Future<void> initialize() async {
    await loadAllMaterials();
  }

  // Load all materials from database
  Future<void> loadAllMaterials() async {
    _isLoading = true;
    notifyListeners();

    try {
      _allMaterials = await _dbService.getAllMaterials();
      _filteredMaterials = _allMaterials;
      _currentCategory = 'all';
      _searchQuery = '';
    } catch (error) {
      if (kDebugMode) {
        print('Error loading materials: $error');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter by category
  Future<void> filterByCategory(String category) async {
    _isLoading = true;
    notifyListeners();

    try {
      if (category == 'all') {
        _filteredMaterials = _allMaterials;
      } else {
        _filteredMaterials = await _dbService.getMaterialsByCategory(category);
      }
      _currentCategory = category;
      _searchQuery = '';
    } catch (error) {
      if (kDebugMode) {
        print('Error filtering by category: $error');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search materials
  void searchMaterials(String query) {
    _searchQuery = query.toLowerCase();
    
    if (_searchQuery.isEmpty) {
      if (_currentCategory == 'all') {
        _filteredMaterials = _allMaterials;
      } else {
        _filteredMaterials = _allMaterials.where((material) {
          return material.category == _currentCategory;
        }).toList();
      }
    } else {
      _filteredMaterials = _allMaterials.where((material) {
        final matchesCategory = _currentCategory == 'all' || 
                              material.category == _currentCategory;
        final matchesSearch = material.title.toLowerCase().contains(_searchQuery) ||
                            material.content.toLowerCase().contains(_searchQuery);
        return matchesCategory && matchesSearch;
      }).toList();
    }
    
    notifyListeners();
  }

  // Toggle bookmark
  Future<void> toggleBookmark(int materialId) async {
    try {
      final material = _allMaterials.firstWhere((m) => m.id == materialId);
      final newBookmarkStatus = !material.isBookmarked;
      
      await _dbService.toggleBookmark(materialId, newBookmarkStatus);
      
      // Update local data
      final updatedMaterial = material.copyWith(isBookmarked: newBookmarkStatus);
      final index = _allMaterials.indexWhere((m) => m.id == materialId);
      
      if (index != -1) {
        _allMaterials[index] = updatedMaterial;
        
        // Update filtered list
        final filteredIndex = _filteredMaterials.indexWhere((m) => m.id == materialId);
        if (filteredIndex != -1) {
          _filteredMaterials[filteredIndex] = updatedMaterial;
        }
        
        notifyListeners();
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error toggling bookmark: $error');
      }
    }
  }

  // Get materials by category for statistics
  int getMaterialCountByCategory(String category) {
    return _allMaterials.where((material) => material.category == category).length;
  }

  // Refresh data
  Future<void> refresh() async {
    await loadAllMaterials();
  }

}