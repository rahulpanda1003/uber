import 'dart:developer';
import 'package:mongo_dart/mongo_dart.dart';
import 'user_model.dart';

class MongoService {
  static late Db _db;
  static late DbCollection _collection;

  static Future<void> connect() async {
    try {
      _db = Db("mongodb://10.0.0.2:27017/uber_clone");
      await _db.open();
      
      // Check for collection, if not exists then create one
      var collections = await _db.getCollectionNames();
      if (!collections.contains('users')) {
        await _db.createCollection('users');
      }
      
      _collection = _db.collection('users');
      log("Connected to MongoDB at 10.0.0.2");
    } catch (e) {
      log("MongoDB Connection Error: $e");
    }
  }

  static Future<void> insertUser(UserModel user) async {
    await _collection.insert(user.toMap());
  }

  static Future<UserModel?> login(String phone, String password) async {
    var data =
        await _collection.findOne({'phone': phone, 'password': password});
    if (data != null) {
      return UserModel.fromMap(data);
    }
    return null;
  }

  static Future<void> updateUser(UserModel user) async {
    await _collection.update(where.id(user.id!), user.toMap());
  }

  static Future<void> deleteUser(ObjectId id) async {
    await _collection.remove(where.id(id));
  }
}