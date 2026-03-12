class Book {
  final String id;
  final String title;
  final String genre; 
  final int pages;
  final bool available;
  final double price; 
  final String? coverUrl;

  Book({
    required this.id,
    required this.title,
    required this.genre,
    required this.pages,
    required this.available,
    required this.price,
    this.coverUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['_id'] ?? '',
      title: json['title'] ?? 'No Title',
      genre: json['genre'] ?? 'Unknown',
      pages: json['pages'] ?? 0,
      available: json['available'] ?? true,
      price: (json['price'] != null) ? (json['price'] as num).toDouble() : 0.0,
      coverUrl: json['coverUrl'],
    );
  }

  //no duplicate books based on id
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Book &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
