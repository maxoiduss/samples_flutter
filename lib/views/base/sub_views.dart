import 'package:flutter/widgets.dart' show Widget, Stack;
import '../widgets/container.dart';

class Nesting {
  const Nesting(this.key, this.viewBuilder);
  factory Nesting.of(Type key) => Nesting(key, () => Stack());

  final Type key;
  final Widget Function() viewBuilder;

  @override int get hashCode => key.hashCode;
  @override bool operator ==(Object other)
   => other is Nesting && key == other.key;

  Widget call() => viewBuilder.call();
}

class SubViews extends Container<Nesting> {
  SubViews({super.tkey});
}