import 'package:flutter/material.dart';
import '../models/models.dart';
import 'views.dart';

StatisticAggregator get statistics => App.statistics;

extension ViewStateExtension<VM extends ViewModelBase, V extends ViewBase> on ViewStateBase<V, VM>
{
  void Function() onPressed(void Function() func) => ()
  {
    statistics.addTapsFor<VM>();
    func();
  };
  Widget startViewSession(Widget widget) {
    statistics.startSessionFor<VM>();
    return widget;
  }
}
extension ViewExtension<VM extends ViewModelBase> on ViewStatelessBase<VM> 
{
  void Function() onPressed(void Function() func) => ()
  {
    statistics.addTapsFor<VM>();
    return func();
  };
  Widget startViewSession(Widget widget) {
    statistics.startSessionFor<VM>();
    return widget;
  }
}