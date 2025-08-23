import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/models.dart';

class WorkerProvider extends Provider<WorkerCollector> {
  WorkerProvider({super.key, super.lazy, super.child, super.builder,
    required this.collection})
  : super(create: (context) => collection);

  final WorkerCollector collection;

  static TWorker of<TWorker extends WorkerBase>(BuildContext context) {
    final workerCollection = Provider.of<WorkerCollector>(context, listen: false);
    return workerCollection.get<TWorker>();
  }
}