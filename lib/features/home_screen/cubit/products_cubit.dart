import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/home_screen/repos/home_repo.dart';
import 'package:ecommerce_app/models/products_model.dart';
import 'package:meta/meta.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final HomeRepo _homeRepo;
  ProductsCubit(this._homeRepo) : super(ProductsInitial());
  void fetchProducts() async {
    emit(ProductsLoading());
    final res = await _homeRepo.getProducts();
    res.fold(
      (error) {
        emit(ProductsError(error));
      },
      (right) {
        emit(ProductsLoaded(right));
      },
    );
  }

  void fetchCategoryProducts(String catName) async {
    emit(ProductsLoading());
    final res = await _homeRepo.getCategoryProducts(catName);
    res.fold(
      (error) {
        emit(ProductsError(error));
      },
      (right) {
        emit(ProductsLoaded(right));
      },
    );
  }
}
