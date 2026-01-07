import 'package:flutter/material.dart';

class Booking {
  final String id;
  final String destinationId;
  final String destinationName;
  final String destinationImage;
  final DateTime startDate;
  final DateTime endDate;
  final int guests;
  final double totalPrice;
  final DateTime bookingDate;

  Booking({
    required this.id,
    required this.destinationId,
    required this.destinationName,
    required this.destinationImage,
    required this.startDate,
    required this.endDate,
    required this.guests,
    required this.totalPrice,
    required this.bookingDate,
  });
}

class BookingProvider extends ChangeNotifier {
  final List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  void addBooking(Booking booking) {
    _bookings.add(booking);
    notifyListeners();
  }
}
