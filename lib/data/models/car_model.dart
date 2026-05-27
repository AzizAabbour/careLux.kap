/// Car data model with all required fields.
class CarModel {
  final String id;
  final String brand;
  final String model;
  final double price;
  final int year;
  final String fuelType;
  final String transmission;
  final double rating;
  final String status; // available, sold, reserved
  final String category; // SUV, Sedan, Sports, Electric, Luxury, Truck
  final List<String> images;
  final String description;
  final int mileage;
  final String color;
  final int horsepower;
  final double engineSize;
  final int seats;
  final String drivetrain;
  final String dealerName;
  final String dealerLocation;
  final String dealerPhone;
  final bool isFeatured;
  final DateTime createdAt;

  const CarModel({
    required this.id,
    required this.brand,
    required this.model,
    required this.price,
    required this.year,
    required this.fuelType,
    required this.transmission,
    required this.rating,
    required this.status,
    required this.category,
    required this.images,
    required this.description,
    required this.mileage,
    required this.color,
    required this.horsepower,
    required this.engineSize,
    required this.seats,
    required this.drivetrain,
    required this.dealerName,
    required this.dealerLocation,
    required this.dealerPhone,
    this.isFeatured = false,
    required this.createdAt,
  });

  CarModel copyWith({
    String? id,
    String? brand,
    String? model,
    double? price,
    int? year,
    String? fuelType,
    String? transmission,
    double? rating,
    String? status,
    String? category,
    List<String>? images,
    String? description,
    int? mileage,
    String? color,
    int? horsepower,
    double? engineSize,
    int? seats,
    String? drivetrain,
    String? dealerName,
    String? dealerLocation,
    String? dealerPhone,
    bool? isFeatured,
    DateTime? createdAt,
  }) {
    return CarModel(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      price: price ?? this.price,
      year: year ?? this.year,
      fuelType: fuelType ?? this.fuelType,
      transmission: transmission ?? this.transmission,
      rating: rating ?? this.rating,
      status: status ?? this.status,
      category: category ?? this.category,
      images: images ?? this.images,
      description: description ?? this.description,
      mileage: mileage ?? this.mileage,
      color: color ?? this.color,
      horsepower: horsepower ?? this.horsepower,
      engineSize: engineSize ?? this.engineSize,
      seats: seats ?? this.seats,
      drivetrain: drivetrain ?? this.drivetrain,
      dealerName: dealerName ?? this.dealerName,
      dealerLocation: dealerLocation ?? this.dealerLocation,
      dealerPhone: dealerPhone ?? this.dealerPhone,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'price': price,
      'year': year,
      'fuelType': fuelType,
      'transmission': transmission,
      'rating': rating,
      'status': status,
      'category': category,
      'images': images,
      'description': description,
      'mileage': mileage,
      'color': color,
      'horsepower': horsepower,
      'engineSize': engineSize,
      'seats': seats,
      'drivetrain': drivetrain,
      'dealerName': dealerName,
      'dealerLocation': dealerLocation,
      'dealerPhone': dealerPhone,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      id: map['id'] as String,
      brand: map['brand'] as String,
      model: map['model'] as String,
      price: (map['price'] as num).toDouble(),
      year: map['year'] as int,
      fuelType: map['fuelType'] as String,
      transmission: map['transmission'] as String,
      rating: (map['rating'] as num).toDouble(),
      status: map['status'] as String,
      category: map['category'] as String,
      images: List<String>.from(map['images'] as List),
      description: map['description'] as String,
      mileage: map['mileage'] as int,
      color: map['color'] as String,
      horsepower: map['horsepower'] as int,
      engineSize: (map['engineSize'] as num).toDouble(),
      seats: map['seats'] as int,
      drivetrain: map['drivetrain'] as String,
      dealerName: map['dealerName'] as String,
      dealerLocation: map['dealerLocation'] as String,
      dealerPhone: map['dealerPhone'] as String,
      isFeatured: map['isFeatured'] as bool? ?? false,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
