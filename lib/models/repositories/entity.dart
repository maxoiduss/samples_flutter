import 'dart:math';
import '../base/model.dart';

class Entity extends Model {
  Entity();

  late String _name = _getRandomString(5);
  late MapEntry<String, int> record = MapEntry(_name, Random.secure().nextInt(100000));

  String get name => _name;
  set name (String value) {
    _name = value;
    notifyListeners();
  }

  String _getRandomString(int len) {
    const chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return List.generate(len, (index) => chars[Random.secure().nextInt(chars.length)]).join();
  }
}