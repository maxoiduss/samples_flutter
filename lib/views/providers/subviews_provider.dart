import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/views/views.dart';
import '../../models/models.dart';

class SubViewsProvider extends Provider<ViewCollector> {
  SubViewsProvider({super.key, super.lazy, super.child, super.builder,
    required this.collection})
  : super(create: (context) => collection);

  final ViewCollector collection;

  static SubViews of(Type viewType, BuildContext context, {SubViews Function()? nestingsToInit}) {
    final viewCollection = Provider.of<ViewCollector>(context, listen: false);
    final nesting = viewCollection.get<SubViews>(where: (nest) => nest.tkey == viewType, orEmpty: SubViews.new);
    if (nesting.tkey == Object && nestingsToInit != null) {
      final nest = nestingsToInit();
      viewCollection.registerViews({nest});
      return nest;
    }
    return nesting;
  }
}