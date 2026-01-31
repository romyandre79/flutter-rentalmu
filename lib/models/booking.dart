enum BookingStatus { pending, confirmed, inProgress, completed, cancelled }

class Booking {
  final String id;
  final String vehicleId;
  final String userId;
  final String tenantId;
  final String? driverId;
  final String pickupDate;
  final String dropoffDate;
  final String pickupTime;
  final bool withDriver;
  final int totalPrice;
  final BookingStatus status;
  final String createdAt;
  final String customerName;
  final String customerEmail;
  final String customerPhone;

  Booking({
    required this.id,
    required this.vehicleId,
    required this.userId,
    required this.tenantId,
    this.driverId,
    required this.pickupDate,
    required this.dropoffDate,
    required this.pickupTime,
    required this.withDriver,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] as String,
      vehicleId: json['vehicleId'] as String,
      userId: json['userId'] as String,
      tenantId: json['tenantId'] as String,
      driverId: json['driverId'] as String?,
      pickupDate: json['pickupDate'] as String,
      dropoffDate: json['dropoffDate'] as String,
      pickupTime: json['pickupTime'] as String,
      withDriver: json['withDriver'] as bool,
      totalPrice: json['totalPrice'] as int,
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookingStatus.pending,
      ),
      createdAt: json['createdAt'] as String,
      customerName: json['customerName'] as String,
      customerEmail: json['customerEmail'] as String,
      customerPhone: json['customerPhone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicleId': vehicleId,
      'userId': userId,
      'tenantId': tenantId,
      'driverId': driverId,
      'pickupDate': pickupDate,
      'dropoffDate': dropoffDate,
      'pickupTime': pickupTime,
      'withDriver': withDriver,
      'totalPrice': totalPrice,
      'status': status.name,
      'createdAt': createdAt,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
    };
  }

  String get statusLabel {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.inProgress:
        return 'In Progress';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  Booking copyWith({
    String? id,
    String? vehicleId,
    String? userId,
    String? tenantId,
    String? driverId,
    String? pickupDate,
    String? dropoffDate,
    String? pickupTime,
    bool? withDriver,
    int? totalPrice,
    BookingStatus? status,
    String? createdAt,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
  }) {
    return Booking(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      userId: userId ?? this.userId,
      tenantId: tenantId ?? this.tenantId,
      driverId: driverId ?? this.driverId,
      pickupDate: pickupDate ?? this.pickupDate,
      dropoffDate: dropoffDate ?? this.dropoffDate,
      pickupTime: pickupTime ?? this.pickupTime,
      withDriver: withDriver ?? this.withDriver,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      customerPhone: customerPhone ?? this.customerPhone,
    );
  }
}
