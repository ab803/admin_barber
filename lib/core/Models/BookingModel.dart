import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BookingModel {
  final String bookingId;
  final int bookingNumber;
  final double totalPrice;
  final List<String> services;
  final DateTime? date;
  final TimeOfDay? timeSlot; // nullable for safety

  BookingModel({
    required this.bookingId,
    required this.bookingNumber,
    required this.totalPrice,
    required this.services,
    required this.date,
    required this.timeSlot,
  });

  factory BookingModel.fromMap(Map<String, dynamic> map, String documentId) {
    return BookingModel(
      bookingId: documentId,
      bookingNumber: (map['bookingNumber'] as num?)?.toInt() ?? 0,
      totalPrice: (map['totalPrice'] as num?)?.toDouble() ?? 0.0,
      services: List<String>.from(map['services'] ?? []),
      date: map['date'] != null
          ? (map['date'] as Timestamp).toDate()
          : null,
      timeSlot: map['time'] != null
          ? TimeOfDay(
        hour: (map['time']['hour'] as num?)?.toInt() ?? 0,
        minute: (map['time']['minute'] as num?)?.toInt() ?? 0,
      )
          : const TimeOfDay(hour: 0, minute: 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'bookingId': bookingId,
      'bookingNumber': bookingNumber,
      'totalPrice': totalPrice,
      'services': services,
      'date': date != null ? Timestamp.fromDate(date!) : null,
      'timeSlot': timeSlot != null
          ? {'hour': timeSlot!.hour, 'minute': timeSlot!.minute}
          : null,
    };
  }
}
