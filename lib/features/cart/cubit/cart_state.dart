part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

final class LoadingCart extends CartState {}

final class SuccessGettingCart extends CartState {
  final CartModel cartModel;
  SuccessGettingCart(this.cartModel);
}

final class ErrorGettingCart extends CartState {
  final String message;
  ErrorGettingCart(this.message);
}

final class AddingToCart extends CartState {}

final class SuccessAddingCart extends CartState {
  final CartModel cart;
  SuccessAddingCart(this.cart);
}

final class ErrorAddingCart extends CartState {
  final String message;
  ErrorAddingCart(this.message);
}
