class Recipe {
  final int? id;
  final String title;
  final String category;
  final String ingredients;
  final String steps;
  final String? note;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Recipe({
    this.id,
    required this.title,
    required this.category,
    required this.ingredients,
    required this.steps,
    this.note,
    this.createdAt,
    this.updatedAt,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      ingredients: json['ingredients'] ?? '',
      steps: json['steps'] ?? '',
      note: json['note'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'category': category,
      'ingredients': ingredients,
      'steps': steps,
      'note': note,
    };
  }

  // Helper method to get estimated cooking time based on category
  String get estimatedTime {
    switch (category) {
      case 'Sarapan':
        return '20 Menit';
      case 'Makan Siang':
        return '45 Menit';
      case 'Makan Malam':
        return '60 Menit';
      case 'Dessert':
        return '30 Menit';
      default:
        return '30 Menit';
    }
  }

  // Helper method to get image path based on recipe title
  String get imagePath {
    final Map<String, String> imageMap = {
      'Nasi Goreng Spesial': 'assets/images/nasi-goreng-spesial.png',
      'Ayam Bakar Madu': 'assets/images/ayam-bakar-madu.png',
      'Soto Ayam Kuning': 'assets/images/soto-ayam-kuning.png',
      'Puding Coklat': 'assets/images/puding-cokelat.png',
      'Roti Bakar Kaju': 'assets/images/roti-bakar-keju.png',
      'Mie Goreng Spesial': 'assets/images/mie-goreng-spesial.png',
      'Sate Ayam': 'assets/images/sate-ayam.png',
      'Es Cendol': 'assets/images/es-cendol.png',
    };
    return imageMap[title] ?? '';
  }

  // Check if recipe has an image
  bool get hasImage => imagePath.isNotEmpty;
}
