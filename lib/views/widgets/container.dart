import 'package:flutter/material.dart' show ValueKey, Key;
import 'package:flutter/widgets.dart' as widgets;

class Container<T> extends widgets.Container {
  Container({this.tkey = Object});

  final Type tkey;
  final List<T> _children = [];
  
  List<T> get children => _children;
  T? get first => children.first;
  bool get isEmpty => children.isEmpty;
  
  T firstWhere(bool Function(T) test, {T Function()? orElse})
   => children.firstWhere(test, orElse: orElse);

  bool contains(T item) => children.contains(item);
  void add(T item) => children.add(item);
  void addAll(List<T> views) => children.addAll(views);
  void insert(int i, T item) => children.insert(i, item);
  bool remove(T item) => children.remove(item);
  void reinsert(T item) {
    remove(item);
    insert(0, item);
  }

  @override Key? get key => ValueKey(tkey);
}