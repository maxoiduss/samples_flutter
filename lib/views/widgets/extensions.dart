import 'package:flutter/material.dart';

extension WidgetExtension on Widget
{
  Icon getRandomIcon(int index, int value) {
    Icon? icon;
    do {
      try {
        icon = Icon(IconData(value, fontFamily: 'MaterialIcons'));
      }
      catch(_) { icon = null; }
    }
    while (icon == null);
    return icon;
  }
}