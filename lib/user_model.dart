import 'package:mongo_dart/mongo_dart.dart';

class UserModel {
  ObjectId? id;
  String name;
  String phone;
  String password;
  String type; // 'user' or 'driver'
  double lat;
  double lng;
  String? taxiModel; // sedan, hatchback, MPV, SUV
  String? carNameModel;
  String? carColor;
  bool isAvailable;

  UserModel({
    this.id,
    required this.name,
    required this.phone,
    required this.password,
    required this.type,
    required this.lat,
    required this.lng,
    this.taxiModel,
    this.carNameModel,
    this.carColor,
    this.isAvailable = false,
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
      'taxiModel': taxiModel,
      'carNameModel': carNameModel,
      'carColor': carColor,
      'isAvailable': isAvailable,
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
      taxiModel: map['taxiModel'],
      carNameModel: map['carNameModel'],
      carColor: map['carColor'],
      isAvailable: map['isAvailable'] ?? false,
    );
  }

  String get googleMapLink => 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
}