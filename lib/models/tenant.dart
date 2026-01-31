class Tenant {
  final String id;
  final String name;
  final String? logo;
  final String location;
  final double rating;
  final int reviews;
  final double lat;
  final double lng;

  Tenant({
    required this.id,
    required this.name,
    this.logo,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.lat,
    required this.lng,
  });

  factory Tenant.fromJson(Map<String, dynamic> json) {
    return Tenant(
      id: json['id'] as String,
      name: json['name'] as String,
      logo: json['logo'] as String?,
      location: json['location'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviews: json['reviews'] as int,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'location': location,
      'rating': rating,
      'reviews': reviews,
      'lat': lat,
      'lng': lng,
    };
  }
}
