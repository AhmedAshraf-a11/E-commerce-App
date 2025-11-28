import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/networking/api_endpoints.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  Dio? dio;
  DioHelper() {
    // this expression equal to if(dio == null) {code}
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  Future<Response?> getRequest({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    try {
      Response response = await dio!.get(endPoint, queryParameters: query);
      return response;
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<Response> postRequest({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await dio!.post(endPoint, data: data);
      return response;
    } catch (e) {
      log(e.toString());
      /*'rethrow' keyword means that if an error happend here in this block of
    code then throw this error (pass it) to the class or method (AuthRepo.login)
    that is calling this sub method (postRequest)
    */
      rethrow;
    }
  }

  Future<Response> putRequest({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await dio!.put(endPoint, data: data);
      return response;
    } catch (e) {
      log(e.toString());
      /*'rethrow' keyword means that if an error happend here in this block of
    code then throw this error (pass it) to the class or method (AuthRepo.login)
    that is calling this sub method (postRequest)
    */
      rethrow;
    }
  }
}
