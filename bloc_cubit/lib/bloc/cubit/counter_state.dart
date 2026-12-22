part of 'counter_cubit.dart';

@immutable
sealed class CounterState {}

final class CounterInitial extends CounterState {}

class CounterADD extends CounterState {}

class CounterRemove extends CounterState {}
