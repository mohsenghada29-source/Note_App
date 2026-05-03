class ArticleModel {
  final String? name;
  final String? id;
  final String? description;
  final String? url;
  final String? category;
  final String? language;
  final String? country;
  ArticleModel({
    this.category,
    this.country,
    this.description,
    this.id,
    this.language,
    this.name,
    this.url,
  });
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      name: json["name"],
      description: json["description"],
id:json["id"],
language: json["url"],
category: json["category"],
country: json["country"]
    );
  }
}
