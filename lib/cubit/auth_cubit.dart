import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/repo/auth_repo.dart';
import 'package:ecommerce_app/models/login_response_model.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  AuthCubit(this._authRepo) : super(AuthInitial());
  void Login({required String username, required String password}) async {
    emit(LoadingAuthState());
    final Either<String, LoginResponseModel> res = await _authRepo.login(
      username,
      password,
    );
    res.fold(
      (error) {
        emit(ErrorAuthState(error));
      },
      (right) {
        emit(SuccessAuthState("Login Successfully"));
      },
    );
  }
}
