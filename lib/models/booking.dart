import 'dart:convert';

enum BookingStatus { pending, confirmed, done, canceled }

class Booking {
  final String id;
  final String clientName;
  final String phone;
  final String service;
  final DateTime dateTime;
  final double price;
  final String notes;
  final BookingStatus status;

  Booking({
    required this.id,
    required this.clientName,
    required this.phone,
    required this.service,
    required this.dateTime,
    required this.price,
    required this.notes,
    required this.status,
  });

  Booking copyWith({
    String? clientName,
    String? phone,
    String? service,
    DateTime? dateTime,
    double? price,
    String? notes,
    BookingStatus? status,
  }) {
    return Booking(
      id: id,
      clientName: clientName ?? this.clientName,
      phone: phone ?? this.phone,
      service: service ?? this.service,
      dateTime: dateTime ?? this.dateTime,
      price: price ?? this.price,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'clientName': clientName,
        'phone': phone,
        'service': service,
        'dateTime': dateTime.toIso8601String(),
        'price': price,
        'notes': notes,
        'status': status.name,
      };

  static Booking fromMap(Map<String, dynamic> map) => Booking(
        id: map['id'] as String,
        clientName: map['clientName'] as String,
        phone: map['phone'] as String,
        service: map['service'] as String,
        dateTime: DateTime.parse(map['dateTime'] as String),
        price: (map['price'] as num).toDouble(),
        notes: map['notes'] as String,
        status: BookingStatus.values.firstWhere((e) => e.name == map['status']),
      );

  static String encodeList(List<Booking> items) =>
      jsonEncode(items.map((e) => e.toMap()).toList());

  static List<Booking> decodeList(String raw) {
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(Booking.fromMap).toList();
  }
}
