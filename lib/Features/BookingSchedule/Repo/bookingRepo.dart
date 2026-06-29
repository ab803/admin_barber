import '../../../core/Models/BookingModel.dart';

import '../../../core/Service/Firebase_Store/FireStoreForBooking.dart';

class BookingRepository {
  final FirestoreForBooking _firestoreForBooking;

  BookingRepository(this._firestoreForBooking);

  /// ================== BOOKINGS ==================

  Future<void> addBooking(BookingModel booking) async {
    await _firestoreForBooking.addBooking(booking);
  }

  Future<BookingModel?> getBooking(String bookingId) async {
    return await _firestoreForBooking.getBooking(bookingId);
  }

  Stream<List<BookingModel>> streamBookings() {
    return _firestoreForBooking.streamBookings();
  }

  Future<void> deleteBooking(String bookingId) async {
    await _firestoreForBooking.deleteBooking(bookingId);
  }


}
