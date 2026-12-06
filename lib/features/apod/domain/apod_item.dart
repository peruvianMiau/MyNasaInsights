class ApodItem {
  final String date; // unique per day, used as id
  final String title;
  final String explanation;
  final String mediaType;
  final String imageUrl;
  final String copyright;

  const ApodItem({
    required this.date,
    required this.title,
    required this.explanation,
    required this.mediaType,
    required this.imageUrl,
    required this.copyright,
  });
}
