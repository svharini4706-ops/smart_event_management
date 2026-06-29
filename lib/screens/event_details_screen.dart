import 'package:flutter/material.dart';
import '../models/event_model.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(event.eventName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            // Banner Image
            Image.network(
              event.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    event.eventName,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange),
                      Text(" ${event.rating}"),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    event.fullDescription,
                    style: const TextStyle(fontSize: 16),
                  ),

                  const Divider(height: 30),

                  // DATE & TIME
                  Row(
                    children: [
                      const Icon(Icons.calendar_today),
                      const SizedBox(width: 10),
                      Text(event.date),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.access_time),
                      const SizedBox(width: 10),
                      Text(event.time),
                    ],
                  ),

                  const Divider(height: 30),

                  // VENUE
                  const Text(
                    "Venue Details",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),
                  Text(event.venueDetails),

                  const Divider(height: 30),

                  // ORGANIZER
                  const Text(
                    "Organizer Information",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),
                  Text(event.organizerInformation),

                  const Divider(height: 30),

                  // PRICE + SEATS
                  Text(
                    "Ticket Price: ₹${event.ticketPrice}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Available Seats: ${event.availableSeats}",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const Divider(height: 30),

                  // SCHEDULE
                  const Text(
                    "Event Schedule",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  ...event.eventSchedule.map(
                    (item) => ListTile(
                      leading: const Icon(Icons.check_circle,
                          color: Colors.green),
                      title: Text(item),
                    ),
                  ),

                  const Divider(height: 30),

                  // GALLERY
                  const Text(
                    "Photo Gallery",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: event.photoGallery.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              event.photoGallery[index],
                              width: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const Divider(height: 30),

                  // MAP
                  const Text(
                    "Location Map",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(Icons.map, size: 50),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // BOOK BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.confirmation_num),
                      label: const Text("Book Ticket"),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Ticket Booked Successfully!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}