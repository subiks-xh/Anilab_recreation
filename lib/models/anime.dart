class Anime {
  final String id;
  final String title;
  final String imageUrl;
  final String genre;
  final String rating;
  final String status;
  final bool isHD;
  final String? description;

  const Anime({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.genre,
    required this.rating,
    required this.status,
    this.isHD = false,
    this.description,
  });
}