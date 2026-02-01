import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/home_model.dart';
import '../repository/home_repository.dart';
import 'home_states.dart';


class HomeCubit extends Cubit<HomeState> {
  final HomeRepository _homeRepository;

  HomeCubit({HomeRepository? homeRepository})
      : _homeRepository = homeRepository ?? HomeRepository(),
        super(HomeInitial());

  Future<void> fetchHomeData() async {
    print('HomeCubit: fetchHomeData called');
    emit(HomeLoading());
    try {
      final homeData = await _homeRepository.fetchHomeData();
      print('HomeCubit: Data received - ${homeData.headerTitle}');
      emit(HomeLoaded(homeData));
    } catch (e) {
      print('HomeCubit: Error - $e');
      emit(HomeError(e.toString()));
    }
  }
}
