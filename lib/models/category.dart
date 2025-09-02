class Category {
  final String id;
  final String name;
  final String icon;
  final int itemCount;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    this.itemCount = 0,
  });

  static List<Category> get defaultCategories => [
    Category(
      id: 'all',
      name: 'All Materials',
      icon: '📚',
      itemCount: 0,
    ),
    Category(
      id: 'syntax',
      name: 'Dart Syntax',
      icon: '📝',
      itemCount: 0,
    ),
    Category(
      id: 'dart',
      name: 'Dart Language',
      icon: '🎯',
      itemCount: 0,
    ),
    Category(
      id: 'flutter',
      name: 'Flutter Framework',
      icon: '📱',
      itemCount: 0,
    ),
    Category(
      id: 'practical',
      name: 'Practical Examples',
      icon: '🔧',
      itemCount: 0,
    ),
    Category(
      id: 'quiz',
      name: 'Quiz',
      icon: '❓',
      itemCount: 0,
    ),
  ];

  @override
  String toString() {
    return 'Category(id: $id, name: $name, itemCount: $itemCount)';
  }
}