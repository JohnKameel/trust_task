import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domin/repo/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit(this.repository) : super(HomeInitial());

  Future<void> fetchCategories() async {
    emit(HomeLoading());
    try {
      final categories = await repository.getCategoriesWithMeals();
      emit(HomeLoaded(categories: categories));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
