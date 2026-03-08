import 'package:mongo_dart/mongo_dart.dart';

class BookingModel {
  ObjectId? id;
  ObjectId userId;
  ObjectId driverId;
  String taxiModel;
  DateTime startTime;
  DateTime endTime;
  int durationHours;
  String startOtp;
  String endOtp;
  String status; // 'pending', 'active', 'completed'
  double? userRating;
  double? driverRating;
  String? userReview;
  String? driverReview;

  BookingModel({
    this.id,
    required this.userId,
    required this.driverId,
    required this.taxiModel,
    required this.startTime,
    required this.endTime,
    required this.durationHours,
    required this.startOtp,
    required this.endOtp,
    this.status = 'pending',
    this.userRating,
    this.driverRating,
    this.userReview,
    this.driverReview,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) '_id': id,
      'userId': userId,
      'driverId': driverId,
      'taxiModel': taxiModel,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'durationHours': durationHours,
      'startOtp': startOtp,
      'endOtp': endOtp,
      'status': status,
      'userRating': userRating,
      'driverRating': driverRating,
      'userReview': userReview,
      'driverReview': driverReview,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['_id'],
      userId: map['userId'],
      driverId: map['driverId'],
      taxiModel: map['taxiModel'],
      startTime: DateTime.parse(map['startTime']),
      endTime: DateTime.parse(map['endTime']),
      durationHours: map['durationHours'],
      startOtp: map['startOtp'],
      endOtp: map['endOtp'],
      status: map['status'],
      userRating: map['userRating'] != null ? (map['userRating'] as num).toDouble() : null,
      driverRating: map['driverRating'] != null ? (map['driverRating'] as num).toDouble() : null,
      userReview: map['userReview'],
      driverReview: map['driverReview'],
    );
  }
}