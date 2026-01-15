import 'package:score/feature/home/data/models/sport_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<SportModel> sports;

  HomeLoaded(this.sports);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}

