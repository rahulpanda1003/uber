import 'package:mongo_dart/mongo_dart.dart';

class UserModel {
  ObjectId? id;
  String name;
  String phone;
  String password;
  String type; // 'user' or 'driver'
  double lat;
  double lng;

  UserModel({
    this.id,
    required this.name,
    required this.phone,
    required this.password,
    required this.type,
    required this.lat,
    required this.lng,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) '_id': id,
      'name': name,
      'phone': phone,
      'password': password,
      'type': type,
      'lat': lat,
      'lng': lng,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['_id'],
      name: map['name'],
      phone: map['phone'],
      password: map['password'],
      type: map['type'],
      lat: map['lat'] ?? 0.0,
      lng: map['lng'] ?? 0.0,
    );
  }

  String get googleMapLink => 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
}