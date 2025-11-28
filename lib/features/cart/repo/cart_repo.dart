import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/model/cart_model.dart';
import 'package:ecommerce_app/models/products_model.dart';
import 'package:ecommerce_app/networking/api_endpoints.dart';
import 'package:ecommerce_app/networking/dio_helper.dart';

class CartRepo {
  final DioHelper _dioHelper;
  CartRepo(this._dioHelper);
  Future<Either<String, CartModel>> getUserCart() async {
    try {
      final response = await _dioHelper.getRequest(
        endPoint: ApiEndpoints.carts,
      );
      if (response!.statusCode == 200) {
        CartModel cartModel = CartModel.fromJson(response.data[1]);
        return Right(cartModel);
      } else {
        return const Left("Error in getting cart");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CartModel>> addToCart({
    required String date,
    required ProductsModel product,
    required int quantity,
  }) async {
    try {
      final response = await _dioHelper.putRequest(
        endPoint: ApiEndpoints.carts,
        data: {
          "userId": 2,
          "date": date,
          "prodcuts": [
            {"productId": product.id, "quantity": quantity},
          ],
        },
      );
      if (response.statusCode == 200) {
        CartModel cartModel = CartModel.fromJson(response.data);
        return Right(cartModel);
      } else {
        return const Left("Error in getting cart");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
