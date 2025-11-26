class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? category; // за search endpoint

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      category: json['strCategory'], // нема во filter.php, ама има во search.php
    );
  }
}
