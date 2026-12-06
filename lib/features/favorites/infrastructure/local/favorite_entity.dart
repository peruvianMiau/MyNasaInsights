class FavoriteEntity {
  final String date;
  final String title;
  final String explanation;
  final String mediaType;
  final String imageUrl;
  final String copyright;

  const FavoriteEntity({
    required this.date,
    required this.title,
    required this.explanation,
    required this.mediaType,
    required this.imageUrl,
    required this.copyright,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'title': title,
      'explanation': explanation,
      'media_type': mediaType,
      'image_url': imageUrl,
      'copyright': copyright,
    };
  }

  factory FavoriteEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteEntity(
      date: map['date'] as String,
      title: map['title'] as String,
      explanation: map['explanation'] as String,
      mediaType: map['media_type'] as String,
      imageUrl: map['image_url'] as String,
      copyright: map['copyright'] as String,
    );
  }
}
