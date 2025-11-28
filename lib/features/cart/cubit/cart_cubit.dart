import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/model/cart_model.dart';
import 'package:ecommerce_app/features/cart/repo/cart_repo.dart';
import 'package:ecommerce_app/models/products_model.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepo _cartRepo;
  CartCubit(this._cartRepo) : super(CartInitial());
  fetchCarts() async {
    emit(LoadingCart());
    final Either<String, CartModel> res = await _cartRepo.getUserCart();
    res.fold(
      (error) {
        emit(ErrorGettingCart(error));
      },
      (cart) {
        emit(SuccessGettingCart(cart));
      },
    );
  }

  addCarts(ProductsModel product, int quantity) async {
    emit(AddingToCart());
    DateTime date = DateTime.now();
    final Either<String, CartModel> res = await _cartRepo.addToCart(
      date: date.toString(),
      product: product,
      quantity: quantity,
    );
    res.fold(
      (error) {
        emit(ErrorAddingCart(error));
      },
      (cart) {
        emit(SuccessAddingCart(cart));
      },
    );
  }
}
