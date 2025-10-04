
import 'package:dio/dio.dart';
import 'package:untitled5/SharedThing/shared.dart';

import 'cachHelper.dart';


class DioHelper {
  static Dio? dio;
// static String  MyIP='http://192.168.60.18:8000/api/';
  static init() {
    dio = Dio(BaseOptions(
      baseUrl: MyIP,
      receiveDataWhenStatusError: true,
      // connectTimeout: const Duration(seconds: 500),
      // headers: {'Content-Type': 'application/json'}
    ));
  }

  static Future<Response> getData(
      {required String url,
      Map<String, dynamic>? query,
      //String lang = 'en',
      String? token}) async {
   // dio?.options.headers = {'lang': lang, 'Authorization': token};
    return await dio!.get(url, queryParameters: query);
  }

  static Future<Response> postData(
      {required String url,
     // Map<String, dynamic>? query,
      Map<String, dynamic>? data,
      //String lang = 'en',

      String? token}) async {
   // print('ggggggggggggggg $url');
   //  dio?.options.headers = {
   // 'connectionTimeOut':5000
   //  };
    return await dio!.post(
      url,
     // queryParameters: query,
      data: data,
      options: Options(
        // receiveTimeout: const Duration(seconds: 500)
      )
    );
  }

  static Future<Response> postDataWithToken(
      {required String url,

      Map<String, dynamic>? data,
      //String lang = 'en',
      String? token}) async {
    dio?.options.headers = {
     //'Authorization':"Bearer rbVG0S6yrK7CwssjGr1mAhJAeyhYJyMtjBY2cYZKe8865210"
     'Authorization':"Bearer ${CacheHelper.get(key: "tokenUser")}"
      //'Authorization':"Bearer oQOU4K6b6w81BJ3GTJfAQCa6Rz7WLwzVXS1v2Oriffde1809"
      //'Authorization':"Bearer $token"


    };
    return await dio!.post(
      url,

      data: data,
    );
  }

  static Future<Response> putData(
      {required String url,
      Map<String, dynamic>? query,
      required Map<String, dynamic> data,
      String lang = 'en',
      String? token}) async {
    dio?.options.headers = {
      'lang': lang,
      'Authorization': token,
      'Content-Type': 'application/json'
    };
    return await dio!.put(
      url,
      queryParameters: query,
      data: data,
    );
  }
}
