import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/core/network/statess.dart';
import 'package:practice/data/api/home_api.dart';
import 'package:practice/data/model/model.dart';
import 'package:practice/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(LoadingState());

  Future<void> getNews() async {
    emit(LoadingState());
    {
      final result = await HomeApi.everything();
      switch (result) {
        case Success<News>():
          emit(SuccessState(result.data?.articles ?? []));
        case Error<News>():
          emit(ErrorState(result.message));
      }
    }
  }
}
