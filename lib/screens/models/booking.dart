// screens/models/booking.dart
class Booking {
  final String id;
  final String apartmentId;
  final String apartmentTitle; // for quick display
  final String renterId;
  final String renterName; // for landlord view
  final String startDate; // use String for MVP; can convert to DateTime later
  final String endDate;
  final String status; // e.g., "Pending", "Approved", "Declined"

  Booking({
    required this.id,
    required this.apartmentId,
    required this.apartmentTitle,
    required this.renterId,
    required this.renterName,
    required this.startDate,
    required this.endDate,
    this.status = 'Pending',
  });

  // Convert Booking object to Map (for database/API)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'apartmentId': apartmentId,
      'apartmentTitle': apartmentTitle,
      'renterId': renterId,
      'renterName': renterName,
      'startDate': startDate,
      'endDate': endDate,
      'status': status,
    };
  }

  // Create Booking object from Map (from database/API)
  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] ?? '',
      apartmentId: map['apartmentId'] ?? '',
      apartmentTitle: map['apartmentTitle'] ?? '',
      renterId: map['renterId'] ?? '',
      renterName: map['renterName'] ?? '',
      startDate: map['startDate'] ?? '',
      endDate: map['endDate'] ?? '',
      status: map['status'] ?? 'Pending',
    );
  }
}
