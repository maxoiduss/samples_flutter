import '../base/model.dart';

class Entity extends Model {
  Entity(this._name);

  String _name;

  String get name => _name;
  set name (String value) {
    _name = value;
    notifyListeners();
  }
}