import 'dart:developer';
import 'package:mongo_dart/mongo_dart.dart';
import 'user_model.dart';
import 'booking_model.dart';

class MongoService {
  static late Db _db;
  static DbCollection? _collection;
  static DbCollection? _bookingCollection;

  static Future<void> connect() async {
    try {
      _db = Db("mongodb://10.0.0.2:27017/uber_clone");
      await _db.open();
      
      // Check for collection, if not exists then create one
      var collections = await _db.getCollectionNames();
      if (!collections.contains('users')) {
        await _db.createCollection('users');
      }
      if (!collections.contains('bookings')) {
        await _db.createCollection('bookings');
      }
      
      _collection = _db.collection('users');
      _bookingCollection = _db.collection('bookings');
      log("Connected to MongoDB at 10.0.0.2");
    } catch (e) {
      log("MongoDB Connection Error: $e");
    }
  }

  static Future<void> insertUser(UserModel user) async {
    await _collection?.insert(user.toMap());
  }

  static Future<UserModel?> login(String phone, String password) async {
    var data =
        await _collection?.findOne({'phone': phone, 'password': password});
    if (data != null) {
      return UserModel.fromMap(data);
    }
    return null;
  }

  static Future<void> updateUser(UserModel user) async {
    await _collection?.update(where.id(user.id!), user.toMap());
  }

  static Future<void> deleteUser(ObjectId id) async {
    await _collection?.remove(where.id(id));
  }

  // --- Booking Features ---

  static Future<UserModel?> findAvailableDriver(String taxiModel) async {
    var data = await _collection?.findOne({
      'type': 'driver',
      'isAvailable': true,
      'taxiModel': taxiModel,
    });
    if (data != null) return UserModel.fromMap(data);
    return null;
  }

  static Future<void> createBooking(BookingModel booking) async {
    await _bookingCollection?.insert(booking.toMap());
  }

  static Future<List<BookingModel>> getBookingsForUser(ObjectId userId) async {
    var data = await _bookingCollection?.find(where.eq('userId', userId)).toList();
    return data?.map((e) => BookingModel.fromMap(e)).toList() ?? [];
  }

  static Future<List<BookingModel>> getBookingsForDriver(ObjectId driverId) async {
    var data = await _bookingCollection?.find(where.eq('driverId', driverId)).toList();
    return data?.map((e) => BookingModel.fromMap(e)).toList() ?? [];
  }

  static Future<void> updateBooking(BookingModel booking) async {
    await _bookingCollection?.update(where.id(booking.id!), booking.toMap());
  }

  static Future<UserModel?> getUserById(ObjectId id) async {
    var data = await _collection?.findOne(where.id(id));
    if (data != null) {
      return UserModel.fromMap(data);
    }
    return null;
  }
}