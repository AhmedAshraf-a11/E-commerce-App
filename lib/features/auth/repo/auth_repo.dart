import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/models/login_response_model.dart';
import 'package:ecommerce_app/networking/api_endpoints.dart';
import 'package:ecommerce_app/networking/dio_helper.dart';
import 'package:ecommerce_app/utils/service_locator.dart';
import 'package:ecommerce_app/utils/storage_helper.dart';

class AuthRepo {
  final DioHelper _dioHelper;
  AuthRepo(this._dioHelper);
  Future<Either<String, LoginResponseModel>> login(
    String username,
    String password,
  ) async {
    try {
      final Response response = await _dioHelper.postRequest(
        endPoint: ApiEndpoints.login,
        data: {"username": username, "password": password},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final LoginResponseModel loginResponseModel =
            LoginResponseModel.fromjson(response.data);
        if (loginResponseModel.token != null) {
          await sl<StorageHelper>().saveToken(loginResponseModel.token!);
          return Right(loginResponseModel);
        } else {
          return Left("Token is null");
        }
      } else {
        return Left(_extractErrorMessage(response));
      }
    } on DioException catch (e) {
      // Convert DioException (e.g., 401 Unauthorized) into a friendly error message
      final String message = _extractDioExceptionMessage(e);
      return Left(message);
    } catch (_) {
      return Left("Something went wrong. Please try again.");
    }
  }

  String _extractDioExceptionMessage(DioException e) {
    final Response? response = e.response;
    if (response != null) {
      return _extractErrorMessage(response);
    }
    return e.message ?? "Network error. Please check your connection.";
  }

  String _extractErrorMessage(Response response) {
    final dynamic data = response.data;
    if (data is Map) {
      if (data["message"] is String && (data["message"] as String).isNotEmpty) {
        return data["message"] as String;
      }
      if (data["error"] is String && (data["error"] as String).isNotEmpty) {
        return data["error"] as String;
      }
    }
    return response.statusMessage ??
        "Request failed with status ${response.statusCode}";
  }
}
