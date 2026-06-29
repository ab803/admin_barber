import 'package:flutter/cupertino.dart';
import '../../../core/Models/BookingModel.dart';


@immutable
sealed class BookingState {}

/// Initial State
final class BookingInitial extends BookingState {}

/// Loading States
final class BookingLoading extends BookingState {}

/// Success States
final class BookingLoaded extends BookingState {
  final List<BookingModel> bookings;
  BookingLoaded(this.bookings);
}



final class BookingAdded extends BookingState {}

final class BookingDeleted extends BookingState {}

final class SlotUpdated extends BookingState {}

/// Error State
final class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}
