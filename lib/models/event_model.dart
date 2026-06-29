class Event {
  final int id;
  final String eventName;
  final String category;
  final String organizer;
  final String date;
  final String time;
  final String location;
  final int ticketPrice;
  final double rating;
  final String image;
  final String shortDescription;
  final String fullDescription;
  final String venueDetails;
  final String organizerInformation;
  final int availableSeats;
  final List<dynamic> eventSchedule;
  final List<dynamic> photoGallery;
  final String locationMap;

  Event({
    required this.id,
    required this.eventName,
    required this.category,
    required this.organizer,
    required this.date,
    required this.time,
    required this.location,
    required this.ticketPrice,
    required this.rating,
    required this.image,
    required this.shortDescription,
    required this.fullDescription,
    required this.venueDetails,
    required this.organizerInformation,
    required this.availableSeats,
    required this.eventSchedule,
    required this.photoGallery,
    required this.locationMap,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      eventName: json['eventName'],
      category: json['category'],
      organizer: json['organizer'],
      date: json['date'],
      time: json['time'],
      location: json['location'],
      ticketPrice: json['ticketPrice'],
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
      shortDescription: json['shortDescription'],
      fullDescription: json['fullDescription'],
      venueDetails: json['venueDetails'],
      organizerInformation: json['organizerInformation'],
      availableSeats: json['availableSeats'],
      eventSchedule: json['eventSchedule'],
      photoGallery: json['photoGallery'],
      locationMap: json['locationMap'],
    );
  }
}