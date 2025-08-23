import 'package:flutter/material.dart';
import 'package:samples_flutter/views/views.dart';
import '/models/models.dart';

abstract class Collector<T> {
  const Collector();

  @protected Set<T> get collected;

  void registerAll(Set<T> collected);
  void unregister(T element);

  TT get<TT extends T>({bool Function(TT)? where, TT Function()? orEmpty}) => collected.firstWhere(
    (s) => where != null ? s is TT && where(s) : s is TT,
    orElse: orEmpty)
   as TT;

  T getSafe<TT extends T>({T Function()? orEmpty}) => collected.firstWhere(
    (s) => s is TT,
    orElse: orEmpty);
}

class ServiceCollector extends Collector<ServiceBase> {
  const ServiceCollector();
  static final Set<ServiceBase> _services = {};

  void registerServices(Set<ServiceBase> services) => _services.replaceAll(services);
  void unregisterService(ServiceBase service) => _services.remove(service);

  @override void registerAll(Set<ServiceBase> collected) => registerServices(collected);
  @override void unregister(ServiceBase element) => unregisterService(element);
  @override@protected Set<ServiceBase> get collected => _services;
}

class WorkerCollector extends Collector<WorkerBase> {
  const WorkerCollector();
  static final Set<WorkerBase> _workers = {};

  void registerWorkers(Set<WorkerBase> workers) => _workers.replaceAll(workers);
  void unregisterWorker(WorkerBase worker) => _workers.remove(worker);

  @override void registerAll(Set<WorkerBase> collected) => registerWorkers(collected);
  @override void unregister(WorkerBase element) => unregisterWorker(element);
  @override@protected Set<WorkerBase> get collected => _workers;
}

class ViewModelCollector extends Collector<ViewModelBase> {
  const ViewModelCollector();
  static final Set<ViewModelBase> _viewModels = {};

  String get showCollection
    => _viewModels.map((vm) => "$vm (${vm.hashCode}) - is disp = ${vm.isDisposed}").join(" \n ");

  void registerViewModels(Set<ViewModelBase> viewModels) => _viewModels.replaceAll(viewModels);
  void unregisterViewModel(ViewModelBase viewModel) => _viewModels.remove(viewModel);

  @override void registerAll(Set<ViewModelBase> collected) => registerViewModels(collected);
  @override void unregister(ViewModelBase element) => unregisterViewModel(element);
  @override@protected Set<ViewModelBase> get collected => _viewModels;
}

class ViewCollector extends Collector<Widget> {
  const ViewCollector();
  static final Set<Widget> _widgets = {};

  void registerViews(Set<Widget> views) => _widgets.replaceAll(views);
  void unregisterView(Widget view) => _widgets.remove(view);

  @override void registerAll(Set<Widget> collected) => registerViews(collected);
  @override void unregister(Widget element) => unregisterView(element);
  @override@protected Set<Widget> get collected => _widgets;
}