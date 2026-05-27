/// Notification data model.
class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String type; // booking, new_car, promo, system
  final bool isRead;
  final String? carId;
  final DateTime createdAt;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.isRead = false,
    this.carId,
    required this.createdAt,
  });

  NotificationModel copyWith({
    String? id,
    String? title,
    String? body,
    String? type,
    bool? isRead,
    String? carId,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      carId: carId ?? this.carId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
