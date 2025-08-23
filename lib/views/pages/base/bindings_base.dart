import 'package:flutter/material.dart';

abstract class BindingsBase {
  Widget get asWidget => this as Widget;
}