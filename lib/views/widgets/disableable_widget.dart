import 'package:flutter/material.dart';
import '../views.dart';

class DisableableWidget<TWidget extends Widget>
  extends AbsorbPointer
  implements HasContent
{
  const DisableableWidget({super.key, required this.contents, super.absorbing}) : super(child: contents);

  final TWidget contents;
  
  @override Widget Function()? get content => () => contents;
}