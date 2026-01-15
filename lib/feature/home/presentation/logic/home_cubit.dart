import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:score/core/error/failure.dart';
import 'package:score/feature/home/domain/usecases/get_sports_usecase.dart';
import 'package:score/feature/home/presentation/logic/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetSportsUseCase getSportsUseCase;

  HomeCubit({required this.getSportsUseCase}) : super(HomeInitial());

  Future<void> getSports() async {
    emit(HomeLoading());
    
    try {
      final sports = await getSportsUseCase();
      emit(HomeLoaded(sports));
    } on Failure catch (failure) {
      emit(HomeError(failure.message));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}

