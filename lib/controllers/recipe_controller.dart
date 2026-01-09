import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';

class RecipeController extends ChangeNotifier {
  final RecipeService _service = RecipeService();

  List<Recipe> _recipes = [];
  List<Recipe> _filteredRecipes = [];
  Map<String, int> _stats = {};
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Recipe> get recipes => _recipes;
  List<Recipe> get filteredRecipes => _filteredRecipes;
  Map<String, int> get stats => _stats;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Get recent recipes (max 5)
  List<Recipe> get recentRecipes {
    final sorted = List<Recipe>.from(_recipes);
    sorted.sort((a, b) {
      if (a.createdAt == null || b.createdAt == null) return 0;
      return b.createdAt!.compareTo(a.createdAt!);
    });
    return sorted.take(5).toList();
  }

  // Load all recipes
  Future<void> loadRecipes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _recipes = await _service.getRecipes();
      if (_recipes.isEmpty) {
        _recipes = _getSampleRecipes();
      }
      _applyFilter();
      _updateStats();
    } catch (e) {
      // Use sample data when API fails
      _recipes = _getSampleRecipes();
      _applyFilter();
      _updateStats();
      _error = null; // Clear error since we have fallback data
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _updateStats() {
    _stats = {
      'Total Resep': _recipes.length,
      'Sarapan': _recipes.where((r) => r.category == 'Sarapan').length,
      'Makan Siang': _recipes.where((r) => r.category == 'Makan Siang').length,
      'Makan Malam': _recipes.where((r) => r.category == 'Makan Malam').length,
      'Dessert': _recipes.where((r) => r.category == 'Dessert').length,
    };
  }

  // Sample recipes based on design layout
  List<Recipe> _getSampleRecipes() {
    return [
      Recipe(
        id: 1,
        title: 'Nasi Goreng Spesial',
        category: 'Sarapan',
        ingredients:
            'Nasi Putih (2 piring)\nTelur (2 butir)\nBawang Merah (3 siung)\nKecap Manis (2 sdm)',
        steps:
            'Panaskan minyak\nTumis bumbu halus\nMasukkan nasi dan bahan lain\nMasak hingga matang',
        note: 'Tambahkan kerupuk untuk pelengkap',
        createdAt: DateTime.now(),
      ),
      Recipe(
        id: 2,
        title: 'Ayam Bakar Madu',
        category: 'Makan Malam',
        ingredients:
            'Ayam (1 ekor)\nMadu (3 sdm)\nKecap manis (2 sdm)\nBawang putih (5 siung)\nJahe (2 cm)',
        steps:
            'Lumuri ayam dengan bumbu\nDiamkan 30 menit\nPanggang ayam hingga matang\nOlesi dengan madu',
        note: 'Sajikan dengan nasi hangat',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      Recipe(
        id: 3,
        title: 'Soto Ayam Kuning',
        category: 'Makan Siang',
        ingredients:
            'Ayam (500g)\nKunyit (3 cm)\nBawang putih (4 siung)\nSerai (2 batang)\nDaun jeruk (3 lembar)',
        steps:
            'Rebus ayam hingga empuk\nTumis bumbu halus\nMasukkan bumbu ke kuah\nSajikan dengan pelengkap',
        note: 'Tambahkan perasan jeruk nipis',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Recipe(
        id: 4,
        title: 'Puding Coklat',
        category: 'Dessert',
        ingredients:
            'Coklat bubuk (3 sdm)\nSusu cair (500ml)\nGula pasir (100g)\nAgar-agar (1 bungkus)',
        steps:
            'Campur semua bahan\nMasak hingga mendidih\nTuang ke cetakan\nDinginkan di kulkas',
        note: 'Sajikan dengan vla vanila',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      Recipe(
        id: 5,
        title: 'Roti Bakar Kaju',
        category: 'Sarapan',
        ingredients:
            'Roti tawar (4 lembar)\nMentega (2 sdm)\nSelai kacang (3 sdm)\nMadu (1 sdm)',
        steps:
            'Olesi roti dengan mentega\nPanggang hingga kecoklatan\nOlesi dengan selai kacang\nTambahkan madu',
        note: 'Cocok untuk sarapan pagi',
        createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      Recipe(
        id: 6,
        title: 'Mie Goreng Spesial',
        category: 'Makan Siang',
        ingredients:
            'Mie telur (200g)\nTelur (2 butir)\nSayuran (secukupnya)\nKecap manis (2 sdm)\nBawang putih (3 siung)',
        steps:
            'Rebus mie hingga matang\nTumis bawang putih\nMasukkan telur orak-arik\nCampur mie dan bumbu',
        note: 'Tambahkan irisan cabai jika suka pedas',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      Recipe(
        id: 7,
        title: 'Sate Ayam',
        category: 'Makan Malam',
        ingredients:
            'Daging ayam (300g)\nBumbu kacang (100g)\nKecap manis (2 sdm)\nBawang merah (5 butir)',
        steps:
            'Potong ayam dadu\nTusuk dengan tusukan sate\nBakar sambil dioles bumbu\nSajikan dengan lontong',
        note: 'Sajikan dengan acar timun',
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      Recipe(
        id: 8,
        title: 'Es Cendol',
        category: 'Dessert',
        ingredients:
            'Cendol (150g)\nSantan (200ml)\nGula merah cair (100ml)\nEs batu (secukupnya)',
        steps:
            'Siapkan gelas saji\nMasukkan cendol\nTuang santan\nTambahkan gula merah dan es',
        note: 'Minuman segar untuk cuaca panas',
        createdAt: DateTime.now().subtract(const Duration(hours: 7)),
      ),
    ];
  }

  // Set category filter
  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    // Start with all recipes
    List<Recipe> result = List.from(_recipes);

    // Apply category filter
    if (_selectedCategory != 'Semua') {
      result = result.where((r) => r.category == _selectedCategory).toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where((r) {
        return r.title.toLowerCase().contains(query) ||
            r.ingredients.toLowerCase().contains(query);
      }).toList();
    }

    _filteredRecipes = result;
  }

  // Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  // Add new recipe
  Future<bool> addRecipe(Recipe recipe) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newRecipe = await _service.addRecipe(recipe);
      _recipes.add(newRecipe);
      _applyFilter();
      _stats = await _service.getCategoryStats();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update recipe note
  Future<bool> updateRecipeNote(int id, String note) async {
    try {
      final updated = await _service.updateRecipeNote(id, note);
      final index = _recipes.indexWhere((r) => r.id == id);
      if (index != -1) {
        _recipes[index] = updated;
        _applyFilter();
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
