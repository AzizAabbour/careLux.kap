import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/data/models/booking_model.dart';
import 'package:luxe_auto_app/data/datasources/demo_data_source.dart';

/// Booking state notifier.
class BookingNotifier extends StateNotifier<List<BookingModel>> {
  BookingNotifier() : super(DemoDataSource.getBookings());

  Future<bool> createBooking(BookingModel booking) async {
    await Future.delayed(const Duration(milliseconds: 500));
    state = [booking, ...state];
    return true;
  }

  void cancelBooking(String bookingId) {
    state = state.map((b) {
      if (b.id == bookingId) return b.copyWith(status: 'cancelled');
      return b;
    }).toList();
  }

  void updateStatus(String bookingId, String status) {
    state = state.map((b) {
      if (b.id == bookingId) return b.copyWith(status: status);
      return b;
    }).toList();
  }
}

final bookingProvider =
    StateNotifierProvider<BookingNotifier, List<BookingModel>>(
  (ref) => BookingNotifier(),
);

/// Selected date for booking.
final selectedBookingDateProvider = StateProvider<DateTime?>((ref) => null);

/// Selected time slot for booking.
final selectedTimeSlotProvider = StateProvider<String?>((ref) => null);
