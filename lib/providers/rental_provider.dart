import 'package:flutter/foundation.dart';
import '../models/tenant.dart';
import '../models/vehicle.dart';
import '../models/booking.dart';

class RentalProvider with ChangeNotifier {
  final List<Tenant> _tenants = [];
  final List<Vehicle> _vehicles = [];
  final List<Booking> _bookings = [];
  bool _isLoading = false;

  List<Tenant> get tenants => _tenants;
  List<Vehicle> get vehicles => _vehicles;
  List<Booking> get bookings => _bookings;
  bool get isLoading => _isLoading;

  List<Vehicle> get availableVehicles =>
      _vehicles.where((v) => v.available).toList();

  RentalProvider() {
    _loadDemoData();
  }

  void _loadDemoData() {
    // Demo Tenants
    _tenants.addAll([
      Tenant(
        id: 'bali-rent-car',
        name: 'Bali Rent Car',
        location: 'Kuta, Bali',
        rating: 4.8,
        reviews: 234,
        lat: -8.7225,
        lng: 115.1689,
      ),
      Tenant(
        id: 'scooter-bali',
        name: 'Scooter Bali',
        location: 'Seminyak, Bali',
        rating: 4.7,
        reviews: 156,
        lat: -8.69,
        lng: 115.1554,
      ),
      Tenant(
        id: 'premium-cars',
        name: 'Premium Cars Bali',
        location: 'Nusa Dua, Bali',
        rating: 4.9,
        reviews: 89,
        lat: -8.8007,
        lng: 115.2283,
      ),
    ]);

    // Demo Vehicles
    _vehicles.addAll([
      Vehicle(
        id: 'v1',
        tenantId: 'bali-rent-car',
        name: 'Toyota Avanza',
        category: VehicleCategory.car,
        image: 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=800',
        seats: 7,
        transmission: Transmission.automatic,
        fuel: FuelType.petrol,
        price: 350000,
        rating: 4.8,
        features: ['AC', 'Bluetooth', 'USB', 'GPS'],
        description: 'Perfect family MPV for comfortable trips around Bali.',
        lat: -8.7225,
        lng: 115.1689,
        available: true,
      ),
      Vehicle(
        id: 'v2',
        tenantId: 'scooter-bali',
        name: 'Honda PCX 160',
        category: VehicleCategory.motorcycle,
        image: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
        seats: 2,
        transmission: Transmission.automatic,
        fuel: FuelType.petrol,
        price: 100000,
        rating: 4.7,
        features: ['Helmet', 'Phone Holder', 'Storage'],
        description: 'Premium scooter for exploring Bali with style.',
        lat: -8.69,
        lng: 115.1554,
        available: true,
      ),
      Vehicle(
        id: 'v3',
        tenantId: 'premium-cars',
        name: 'Toyota Innova',
        category: VehicleCategory.car,
        image: 'https://images.unsplash.com/photo-1583121274602-3e2820c69888?w=800',
        seats: 7,
        transmission: Transmission.automatic,
        fuel: FuelType.diesel,
        price: 550000,
        rating: 4.9,
        features: ['AC', 'Leather Seats', 'GPS', 'Camera'],
        description: 'Spacious and powerful SUV for any adventure.',
        lat: -8.8007,
        lng: 115.2283,
        available: true,
      ),
      Vehicle(
        id: 'v4',
        tenantId: 'bali-rent-car',
        name: 'Hiace Commuter',
        category: VehicleCategory.van,
        image: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800',
        seats: 16,
        transmission: Transmission.manual,
        fuel: FuelType.diesel,
        price: 850000,
        rating: 4.6,
        features: ['AC', 'Reclining Seats', 'Large Luggage'],
        description: 'Ideal for group travel and corporate events.',
        lat: -8.7225,
        lng: 115.1689,
        available: true,
      ),
      Vehicle(
        id: 'v5',
        tenantId: 'premium-cars',
        name: 'Mercedes E-Class',
        category: VehicleCategory.luxury,
        image: 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800',
        seats: 5,
        transmission: Transmission.automatic,
        fuel: FuelType.petrol,
        price: 2500000,
        rating: 4.9,
        features: ['Premium Sound', 'Leather', 'Sunroof', 'WiFi'],
        description: 'Experience luxury and sophistication.',
        lat: -8.8007,
        lng: 115.2283,
        available: true,
      ),
      Vehicle(
        id: 'v6',
        tenantId: 'scooter-bali',
        name: 'Yamaha NMAX',
        category: VehicleCategory.motorcycle,
        image: 'https://images.unsplash.com/photo-1609630875171-b1321377ee65?w=800',
        seats: 2,
        transmission: Transmission.automatic,
        fuel: FuelType.petrol,
        price: 85000,
        rating: 4.8,
        features: ['Helmet', 'Phone Holder'],
        description: 'Fuel-efficient scooter for daily commuting.',
        lat: -8.69,
        lng: 115.1554,
        available: true,
      ),
      Vehicle(
        id: 'v7',
        tenantId: 'bali-rent-car',
        name: 'Honda Jazz',
        category: VehicleCategory.car,
        image: 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800',
        seats: 5,
        transmission: Transmission.automatic,
        fuel: FuelType.petrol,
        price: 300000,
        rating: 4.5,
        features: ['AC', 'Bluetooth', 'USB'],
        description: 'Compact city car with great fuel economy.',
        lat: -8.7225,
        lng: 115.1689,
        available: true,
      ),
      Vehicle(
        id: 'v8',
        tenantId: 'premium-cars',
        name: 'BMW X5',
        category: VehicleCategory.luxury,
        image: 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800',
        seats: 5,
        transmission: Transmission.automatic,
        fuel: FuelType.diesel,
        price: 3500000,
        rating: 4.9,
        features: ['Premium Sound', 'Panoramic Roof', 'Massage Seats'],
        description: 'Premium SUV with ultimate comfort.',
        lat: -8.8007,
        lng: 115.2283,
        available: true,
      ),
    ]);
  }

  Tenant? getTenantById(String id) {
    try {
      return _tenants.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  Vehicle? getVehicleById(String id) {
    try {
      return _vehicles.firstWhere((v) => v.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Vehicle> filterVehicles({
    VehicleCategory? category,
    String? search,
  }) {
    var result = _vehicles.where((v) => v.available).toList();

    if (category != null) {
      result = result.where((v) => v.category == category).toList();
    }

    if (search != null && search.isNotEmpty) {
      final query = search.toLowerCase();
      result = result.where((v) {
        return v.name.toLowerCase().contains(query) ||
            v.description.toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  List<Booking> getBookingsByUser(String userId) {
    return _bookings.where((b) => b.userId == userId).toList();
  }

  Future<String> createBooking({
    required String vehicleId,
    required String userId,
    required String tenantId,
    required String pickupDate,
    required String dropoffDate,
    required String pickupTime,
    required bool withDriver,
    required int totalPrice,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1000));

    final id = 'RM-${DateTime.now().millisecondsSinceEpoch.toString().substring(7).toUpperCase()}';
    
    final booking = Booking(
      id: id,
      vehicleId: vehicleId,
      userId: userId,
      tenantId: tenantId,
      pickupDate: pickupDate,
      dropoffDate: dropoffDate,
      pickupTime: pickupTime,
      withDriver: withDriver,
      totalPrice: totalPrice,
      status: BookingStatus.pending,
      createdAt: DateTime.now().toIso8601String(),
      customerName: customerName,
      customerEmail: customerEmail,
      customerPhone: customerPhone,
    );

    _bookings.insert(0, booking);
    
    _isLoading = false;
    notifyListeners();
    
    return id;
  }

  void updateBookingStatus(String id, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == id);
    if (index != -1) {
      _bookings[index] = _bookings[index].copyWith(status: status);
      notifyListeners();
    }
  }
}
