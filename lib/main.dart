import 'package:flutter/material.dart';
import '/configuration/configuration.dart';
import '/views/views.dart';

void main() {
  Configuration().run();
  
  runApp(const App());
}