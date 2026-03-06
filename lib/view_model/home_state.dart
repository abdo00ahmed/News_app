import 'package:practice/data/model/model.dart';

sealed class HomeState {}

class LoadingState extends HomeState {}

class ErrorState extends HomeState {
  ErrorState(this.error);
  final String error;
}

class SuccessState extends HomeState {
  SuccessState(this.listOfNews);
  final List<Articles> listOfNews;
}
