import 'dart:collection';
import 'dart:math';
import '/models/models.dart';

class ObservableList<E> extends Model implements ListBase<E> {
  final List<E> _innerList = [];
  
  ObservableList();
  ObservableList.fromList(List<E> list) {
    _innerList.addAll(list);
  }

  @override E get first => _innerList.first;
  @override set first (E value) {
    if (_innerList.isEmpty) {
      throw StateError('No elements');
    }
    _innerList[0] = value;
  }
  @override E get last => _innerList.last;
  @override set last (E value) {
    if (_innerList.isEmpty) {
      throw StateError('No elements');
    }
    _innerList[_innerList.length - 1] = value;
  }

  @override E get single => _innerList.single;

  @override E singleWhere(bool Function(E element) test, {E Function()? orElse}) {
    return _innerList.singleWhere(test, orElse: orElse);
  }

  @override ObservableList<E> operator +(List<E> other) {
    return ObservableList<E>()..addAll(_innerList + other);
  }

  @override ObservableList<R> cast<R>() {
    return ObservableList<R>()..addAll(_innerList.cast<R>());
  }

  @override E firstWhere(bool Function(E element) test, {E Function()? orElse}) {
    return _innerList.firstWhere(test, orElse: orElse);
  }

  @override Iterable<E> followedBy(Iterable<E> other) {
    return _innerList.followedBy(other);
  }

  @override void removeWhere(bool Function(E element) test) {
    _innerList.removeWhere(test); notifyListeners();
  }

  @override void retainWhere(bool Function(E element) test) {
    _innerList.retainWhere(test); notifyListeners();
  }

  @override Iterable<E> getRange(int start, int end) {
    return _innerList.getRange(start, end);
  }

  @override void setRange(int start, int end, Iterable<E> iterable, [int skipCount = 0]) {
    _innerList.setRange(start, end, iterable, skipCount); notifyListeners();
  }

  @override E lastWhere(bool Function(E element) test, {E Function()? orElse}) {
    return _innerList.lastWhere(test, orElse: orElse);
  }

  @override int get length => _innerList.length;
  @override set length (int newLength) {
    _innerList.length = newLength;
  }

  @override E operator [](int index) => _innerList[index];

  @override void operator []=(int index, E value) {
    _innerList[index] = value;
    notifyListeners();
  }

  @override void add(E value) {
    _innerList.add(value); notifyListeners();
  }

  @override void addAll(Iterable<E> iterable) {
    _innerList.addAll(iterable); notifyListeners();
  }

  @override void clear() {
    _innerList.clear(); notifyListeners();
  }

  @override bool remove(Object? value) {
    var result = _innerList.remove(value);
    result ? notifyListeners() : {};
    return result;
  }

  @override E removeAt(int index) {
    var result = _innerList.removeAt(index);
    notifyListeners();
    return result;
  }

  @override E removeLast() {
    var result = _innerList.removeLast();
    notifyListeners();
    return result;
  }

  @override void insert(int index, E element) {
    _innerList.insert(index, element); notifyListeners();
  }

  @override void insertAll(int index, Iterable<E> iterable) {
    _innerList.insertAll(index, iterable); notifyListeners();
  }

  @override void sort([int Function(E a, E b)? compare]) {
    _innerList.sort(compare); notifyListeners();
  }

  @override void shuffle([Random? random]) {
    _innerList.shuffle(random); notifyListeners();
  }

  @override Iterable<E> get reversed => _innerList.reversed;

  @override void setAll(int index, Iterable<E> iterable) {
    _innerList.setAll(index, iterable); notifyListeners();
  }

  @override void removeRange(int start, int end) {
    _innerList.removeRange(start, end); notifyListeners();
  }

  @override void fillRange(int start, int end, [E? fillValue]) {
    _innerList.fillRange(start, end, fillValue); notifyListeners();
  }

  @override void replaceRange(int start, int end, Iterable<E> replacements) {
    _innerList.replaceRange(start, end, replacements); notifyListeners();
  }

  @override List<E> sublist(int start, [int? end]) {
    return _innerList.sublist(start, end);
  }

  @override bool any(bool Function(E element) test) {
    return _innerList.any(test);
  }

  @override Map<int, E> asMap() {
    return _innerList.asMap();
  }

  @override bool contains(Object? element) {
    return _innerList.contains(element);
  }

  @override E elementAt(int index) {
    return _innerList.elementAt(index);
  }

  @override bool every(bool Function(E element) test) {
    return _innerList.every(test);
  }

  @override Iterable<T> expand<T>(Iterable<T> Function(E element) f) {
    return _innerList.expand(f);
  }

  @override void forEach(void Function(E element) f) {
    _innerList.forEach(f);
  }

  @override int indexOf(Object? element, [int start = 0]) {
    return _innerList.indexOf(element as E, start);
  }

  @override int lastIndexOf(Object? element, [int? start]) {
    return _innerList.lastIndexOf(element as E, start);
  }

  @override bool get isEmpty => _innerList.isEmpty;

  @override bool get isNotEmpty => _innerList.isNotEmpty;

  @override Iterator<E> get iterator => _innerList.iterator;

  @override String join([String separator = '']) {
    return _innerList.join(separator);
  }

  @override int lastIndexWhere(bool Function(E element) test, [int? start]) {
    return _innerList.lastIndexWhere(test, start);
  }

  @override int indexWhere(bool Function(E element) test, [int start = 0]) {
    return _innerList.indexWhere(test, start);
  }

  @override Iterable<E> take(int count) {
    return _innerList.take(count);
  }

  @override Iterable<E> takeWhile(bool Function(E value) test) {
    return _innerList.takeWhile(test);
  }

  @override Iterable<E> skip(int count) {
    return _innerList.skip(count);
  }

  @override Iterable<E> skipWhile(bool Function(E value) test) {
    return _innerList.skipWhile(test);
  }

  @override List<E> toList({bool growable = true}) {
    return _innerList.toList(growable: growable);
  }

  @override Set<E> toSet() {
    return _innerList.toSet();
  }

  @override Iterable<E> where(bool Function(E element) test) {
    return _innerList.where(test);
  }

  @override Iterable<T> map<T>(T Function(E e) f) {
    return _innerList.map(f);
  }

  @override E reduce(E Function(E value, E element) combine) {
    return _innerList.reduce(combine);
  }

  @override T fold<T>(T initialValue, T Function(T previousValue, E element) combine) {
    return _innerList.fold(initialValue, combine);
  }

  @override Iterable<T> whereType<T>() {
    return _innerList.whereType<T>();
  }
}