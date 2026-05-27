/// Booking data model.
class BookingModel {
  final String id;
  final String carId;
  final String userId;
  final String carBrand;
  final String carModel;
  final String carImage;
  final DateTime bookingDate;
  final String timeSlot;
  final String status; // pending, confirmed, completed, cancelled
  final String? notes;
  final DateTime createdAt;

  const BookingModel({
    required this.id,
    required this.carId,
    required this.userId,
    required this.carBrand,
    required this.carModel,
    required this.carImage,
    required this.bookingDate,
    required this.timeSlot,
    this.status = 'pending',
    this.notes,
    required this.createdAt,
  });

  BookingModel copyWith({
    String? id,
    String? carId,
    String? userId,
    String? carBrand,
    String? carModel,
    String? carImage,
    DateTime? bookingDate,
    String? timeSlot,
    String? status,
    String? notes,
    DateTime? createdAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      userId: userId ?? this.userId,
      carBrand: carBrand ?? this.carBrand,
      carModel: carModel ?? this.carModel,
      carImage: carImage ?? this.carImage,
      bookingDate: bookingDate ?? this.bookingDate,
      timeSlot: timeSlot ?? this.timeSlot,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'carId': carId,
      'userId': userId,
      'carBrand': carBrand,
      'carModel': carModel,
      'carImage': carImage,
      'bookingDate': bookingDate.toIso8601String(),
      'timeSlot': timeSlot,
      'status': status,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] as String,
      carId: map['carId'] as String,
      userId: map['userId'] as String,
      carBrand: map['carBrand'] as String,
      carModel: map['carModel'] as String,
      carImage: map['carImage'] as String,
      bookingDate: DateTime.parse(map['bookingDate'] as String),
      timeSlot: map['timeSlot'] as String,
      status: map['status'] as String? ?? 'pending',
      notes: map['notes'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
