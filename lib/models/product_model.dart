class Product {
  final int id;
  final String title;
  final String description;
  final double rating;
  final int episodeCount;
  final int episodeLength;
  final String status;
  final String ageRating;
  final String ageRatingGuide;
  final String subtype;
  final String thumbnail;
  final String coverImage;
  final String startDate;
  final String endDate;
  final int popularityRank;
  final int ratingRank;
  final int userCount;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.episodeCount,
    required this.episodeLength,
    required this.status,
    required this.ageRating,
    required this.ageRatingGuide,
    required this.subtype,
    required this.thumbnail,
    required this.coverImage,
    required this.startDate,
    required this.endDate,
    required this.popularityRank,
    required this.ratingRank,
    required this.userCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final attrs = json['attributes'] as Map<String, dynamic>? ?? {};
    final posterImage = attrs['posterImage'] as Map<String, dynamic>? ?? {};
    final coverImg = attrs['coverImage'] as Map<String, dynamic>? ?? {};

    return Product(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      title: attrs['canonicalTitle'] ?? attrs['slug'] ?? '',
      description: attrs['synopsis'] ?? attrs['description'] ?? '',
      rating: double.tryParse(attrs['averageRating']?.toString() ?? '0') ?? 0.0,
      episodeCount: attrs['episodeCount'] ?? 0,
      episodeLength: attrs['episodeLength'] ?? 0,
      status: attrs['status'] ?? '',
      ageRating: attrs['ageRating'] ?? '',
      ageRatingGuide: attrs['ageRatingGuide'] ?? '',
      subtype: attrs['subtype'] ?? attrs['showType'] ?? '',
      thumbnail: posterImage['medium'] ?? posterImage['small'] ?? '',
      coverImage: coverImg['small'] ?? coverImg['original'] ?? '',
      startDate: attrs['startDate'] ?? '',
      endDate: attrs['endDate'] ?? '',
      popularityRank: attrs['popularityRank'] ?? 0,
      ratingRank: attrs['ratingRank'] ?? 0,
      userCount: attrs['userCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'rating': rating,
      'episodeCount': episodeCount,
      'episodeLength': episodeLength,
      'status': status,
      'ageRating': ageRating,
      'ageRatingGuide': ageRatingGuide,
      'subtype': subtype,
      'thumbnail': thumbnail,
      'coverImage': coverImage,
      'startDate': startDate,
      'endDate': endDate,
      'popularityRank': popularityRank,
      'ratingRank': ratingRank,
      'userCount': userCount,
    };
  }
}
