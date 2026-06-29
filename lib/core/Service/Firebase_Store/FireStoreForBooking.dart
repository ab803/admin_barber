import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/BookingModel.dart';


class FirestoreForBooking {
  final FirebaseFirestore firestoreForBooking = FirebaseFirestore.instance;

  /// ================== BOOKINGS ==================

  Future<void> addBooking(BookingModel booking) async {
    await firestoreForBooking.collection('booking').doc(booking.bookingId).set(booking.toMap());
  }

  Future<BookingModel?> getBooking(String bookingId) async {
    final doc = await firestoreForBooking.collection('booking').doc(bookingId).get();
    if (doc.exists && doc.data() != null) {
      return BookingModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  Stream<List<BookingModel>> streamBookings() {
    return firestoreForBooking.collection('booking').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => BookingModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<void> deleteBooking(String bookingId) async {
    await firestoreForBooking.collection('booking').doc(bookingId).delete();
  }



}
