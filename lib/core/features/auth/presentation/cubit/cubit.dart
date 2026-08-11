import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurserylink/core/constant/cachehelper.dart';
import 'package:nurserylink/core/network/api.dart';
import 'package:nurserylink/core/network/requestApi.dart';
import 'package:nurserylink/core/features/auth/presentation/cubit/state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // define cubit to use it in the app
  static AuthCubit get(context) => BlocProvider.of<AuthCubit>(context);

  // define dio for dio exception
  Dio dio = Dio();

  // define api and request
  Api api = Api();
  ApiRequest apiRequest = ApiRequest();

  // login
  void login({required String email, required String password}) async{
    try {
      emit(AuthLoading());
      Response response = await apiRequest.post(
        url: api.login,
        data: {'email': email, 'password': password},
      );
      // save token
      String token = response.data['token'];
      Cachehelper.saveData(key: 'token', value: token);
      emit(AuthSuccess());
    } on DioException catch (e) {
      emit(AuthError(e.error.toString()));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
