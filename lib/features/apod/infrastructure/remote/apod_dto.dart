class ApodDto {
  final String date;
  final String title;
  final String explanation;
  final String mediaType;
  final String url;
  final String? thumbnailUrl;
  final String? copyright;

  const ApodDto({
    required this.date,
    required this.title,
    required this.explanation,
    required this.mediaType,
    required this.url,
    this.thumbnailUrl,
    this.copyright,
  });

  factory ApodDto.fromJson(Map<String, dynamic> json) {
    return ApodDto(
      date: (json['date'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      explanation: (json['explanation'] ?? '').toString(),
      mediaType: (json['media_type'] ?? 'image').toString(),
      url: (json['url'] ?? '').toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
      copyright: json['copyright']?.toString().replaceAll('\n', ' ').trim(),
    );
  }
}
