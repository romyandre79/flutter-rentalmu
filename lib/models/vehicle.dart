enum VehicleCategory { car, motorcycle, van, luxury }

enum Transmission { automatic, manual }

enum FuelType { petrol, diesel, electric }

class Vehicle {
  final String id;
  final String tenantId;
  final String name;
  final VehicleCategory category;
  final String image;
  final int seats;
  final Transmission transmission;
  final FuelType fuel;
  final int price; // in IDR per day
  final double rating;
  final List<String> features;
  final String description;
  final double lat;
  final double lng;
  final bool available;

  Vehicle({
    required this.id,
    required this.tenantId,
    required this.name,
    required this.category,
    required this.image,
    required this.seats,
    required this.transmission,
    required this.fuel,
    required this.price,
    required this.rating,
    required this.features,
    required this.description,
    required this.lat,
    required this.lng,
    this.available = true,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as String,
      tenantId: json['tenantId'] as String,
      name: json['name'] as String,
      category: VehicleCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => VehicleCategory.car,
      ),
      image: json['image'] as String,
      seats: json['seats'] as int,
      transmission: Transmission.values.firstWhere(
        (e) => e.name == (json['transmission'] as String).toLowerCase(),
        orElse: () => Transmission.automatic,
      ),
      fuel: FuelType.values.firstWhere(
        (e) => e.name == (json['fuel'] as String).toLowerCase(),
        orElse: () => FuelType.petrol,
      ),
      price: json['price'] as int,
      rating: (json['rating'] as num).toDouble(),
      features: List<String>.from(json['features'] as List),
      description: json['description'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      available: json['available'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tenantId': tenantId,
      'name': name,
      'category': category.name,
      'image': image,
      'seats': seats,
      'transmission': transmission.name,
      'fuel': fuel.name,
      'price': price,
      'rating': rating,
      'features': features,
      'description': description,
      'lat': lat,
      'lng': lng,
      'available': available,
    };
  }

  String get categoryLabel {
    switch (category) {
      case VehicleCategory.car:
        return 'Car';
      case VehicleCategory.motorcycle:
        return 'Motorcycle';
      case VehicleCategory.van:
        return 'Van';
      case VehicleCategory.luxury:
        return 'Luxury';
    }
  }

  String get transmissionLabel {
    switch (transmission) {
      case Transmission.automatic:
        return 'Automatic';
      case Transmission.manual:
        return 'Manual';
    }
  }

  String get fuelLabel {
    switch (fuel) {
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.electric:
        return 'Electric';
    }
  }

  Vehicle copyWith({
    String? id,
    String? tenantId,
    String? name,
    VehicleCategory? category,
    String? image,
    int? seats,
    Transmission? transmission,
    FuelType? fuel,
    int? price,
    double? rating,
    List<String>? features,
    String? description,
    double? lat,
    double? lng,
    bool? available,
  }) {
    return Vehicle(
      id: id ?? this.id,
      tenantId: tenantId ?? this.tenantId,
      name: name ?? this.name,
      category: category ?? this.category,
      image: image ?? this.image,
      seats: seats ?? this.seats,
      transmission: transmission ?? this.transmission,
      fuel: fuel ?? this.fuel,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      features: features ?? this.features,
      description: description ?? this.description,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      available: available ?? this.available,
    );
  }
}
