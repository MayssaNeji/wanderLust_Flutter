import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/booking_provider.dart';

class MyTripsScreen extends StatelessWidget {
  const MyTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = Provider.of<BookingProvider>(context).bookings;
    // Sort bookings by date, most recent first (or upcoming first)
    // For simplicity, just showing list as is
    final reversedBookings = bookings.reversed.toList();

    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background
      appBar: AppBar(
        title: const Text('My Trips', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: reversedBookings.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flight_takeoff, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'No trips booked yet',
                    style: TextStyle(color: Colors.grey[600], fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context), // Go back to profile/home
                    child: const Text('Explore Destinations'),
                  )
                ],
              ).animate().fadeIn(),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reversedBookings.length,
              itemBuilder: (context, index) {
                final booking = reversedBookings[index];
                final isUpcoming = booking.startDate.isAfter(DateTime.now());

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Trip Header with Image
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              booking.destinationImage,
                              height: 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: isUpcoming ? Colors.teal : Colors.grey,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                isUpcoming ? 'Upcoming' : 'Past',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(
                                   booking.destinationName,
                                   style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                                 ),
                                 Text(
                                   '\$${booking.totalPrice.toStringAsFixed(0)}',
                                   style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 18),
                                 ),
                               ],
                             ),
                             const SizedBox(height: 8),
                             Row(
                               children: [
                                 const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                 const SizedBox(width: 8),
                                 Text(
                                   '${DateFormat('MMM dd').format(booking.startDate)} - ${DateFormat('MMM dd, yyyy').format(booking.endDate)}',
                                   style: const TextStyle(color: Colors.grey),
                                 ),
                               ],
                             ),
                             const SizedBox(height: 8),
                             Row(
                               children: [
                                 const Icon(Icons.person, size: 16, color: Colors.grey),
                                 const SizedBox(width: 8),
                                 Text(
                                   '${booking.guests} Guests',
                                    style: const TextStyle(color: Colors.grey),
                                 ),
                               ],
                             ),
                          ],
                        ),
                      )
                    ],
                  ),
                ).animate().fadeIn(delay: (100 * index).ms).slideX();
              },
            ),
    );
  }
}
