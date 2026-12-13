import 'package:jaspr_riverpod/jaspr_riverpod.dart';

abstract class BaseLogic<T> extends Notifier<T> {
  void changeState(T Function(T current) updater) => state = updater(state);
}
