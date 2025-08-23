import '../models/models.dart';

abstract interface class PredefinedServices
{
  static const ServiceCollector collectionServices = ServiceCollector();
  static const WorkerCollector collectionWorkers = WorkerCollector();
  static const ViewModelCollector collectionViewModels = ViewModelCollector();
  static const ViewCollector collectionViews = ViewCollector();
  static StatisticAggregator statistics = StatisticAggregator();
  static TokenService tokens = TokenService();
}