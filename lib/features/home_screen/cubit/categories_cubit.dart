import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/home_screen/repos/home_repo.dart';
import 'package:meta/meta.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final HomeRepo _homeRepo;
  CategoriesCubit(this._homeRepo) : super(CategoriesInitial());
  void fetchCategories() async {
    final res = await _homeRepo.getCategories();
    res.fold(
      (error) {
        emit(CategoriesError(error));
      },
      (categories) {
        emit(CategoriesLoaded(categories));
      },
    );
  }
}
