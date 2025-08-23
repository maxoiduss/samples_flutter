import '../../views.dart';

abstract interface class AboutPageBindings implements BindingsBase {
  String get title;
  String get message1;
  String get message2;
  String get message3;
  String get sendButtText;
  
  void titlePressed();
}