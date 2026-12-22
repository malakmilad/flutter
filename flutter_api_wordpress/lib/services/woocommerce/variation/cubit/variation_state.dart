part of 'variation_cubit.dart';

@immutable
sealed class VariationState {}

final class VariationInitial extends VariationState {}

class VariationLoading extends VariationState {}

class VariationLoaded extends VariationState {}

class VariationError extends VariationState {}
