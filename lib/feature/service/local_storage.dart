import 'package:hive_flutter/hive_flutter.dart';
class LocalStorage {
  // singleton design pattern
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  static Future<void> init()async{
    await Hive.initFlutter();
  }
  Future<Box> open(String boxName) async {
    Box box = await Hive.openBox(boxName);
    return box;
  }

  Future<void> close() async {
    await Hive.close();
  }
  Future<void> store(String boxName, String key, String value)async{
    Box box = await open(boxName);
    await box.put(key, value);
  }
  Future<String?> getString(String boxName, String key)async{
    try{
      Box box = await open(boxName);
      return box.get(key);
    }
    catch(e)
    {
      print(e.toString());
    }
    return null;
  }
}
