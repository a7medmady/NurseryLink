import 'package:dio/dio.dart';

class ApiRequest {
  final Dio dio = Dio();

  // post request
  Future<Response> post({
    required String url,
    required Map<String, dynamic> data,
  }) async{
    return await dio.post(
      url, data: data,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
        },
      )
      );
  }




  // get request
  Future<Response> get({
    required String url,
  }) async{
    return await dio.get(url);
  }



  // delete request
  Future<Response> delete({
    required String url,
  }) async{
    return await dio.delete(url);
  }


  // put request
  Future<Response> put({
    required String url,
    required Map<String, dynamic> data,
  }) async{
    return await dio.put(url, data: data);
  }


  // patch request
  Future<Response> patch({
    required String url,
    required Map<String, dynamic> data,
  }) async{
    return await dio.patch(url, data: data);
  }
}
