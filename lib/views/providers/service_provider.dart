import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';

class ServiceProvider extends Provider<ServiceCollector> {
  ServiceProvider({super.key, super.lazy, super.child, super.builder,
    required this.collection})
  : super(create: (context) => collection);

  final ServiceCollector collection;

  static TService of<TService extends ServiceBase<TService>>(BuildContext context) {
    final serviceCollection = Provider.of<ServiceCollector>(context, listen: false);
    return serviceCollection.get<TService>();
  }
}