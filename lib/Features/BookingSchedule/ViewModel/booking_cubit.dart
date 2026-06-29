import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../core/Models/BookingModel.dart';

import '../Repo/bookingRepo.dart';
import 'booking_state.dart';



class BookingCubit extends Cubit<BookingState> {
  final BookingRepository bookingRepository;

  BookingCubit(this.bookingRepository) : super(BookingInitial());

  /// 🔹 Fetch all bookings
  Future<void> fetchBookings() async {
    try {
      emit(BookingLoading());
        await bookingRepository.streamBookings().listen((bookings) {
        emit(BookingLoaded(bookings ));
      }
      );

    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }



  /// 🔹 Add a new booking
  Future<void> addBooking(BookingModel booking) async {
    try {
      emit(BookingLoading());
      await bookingRepository.addBooking(booking);
      emit(BookingAdded());
      await fetchBookings(); // refresh list
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  /// 🔹 Delete a booking
  Future<void> deleteBooking(String bookingId) async {
    try {
      emit(BookingLoading());
      await bookingRepository.deleteBooking(bookingId);
      emit(BookingDeleted());
      await fetchBookings(); // refresh list
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }


  }


