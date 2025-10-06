import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:finz/Share/utils.dart';
import 'package:finz/share/app_exceptions.dart';
import 'package:finz/share/repository/user_agent_repository.dart';
import 'package:finz/share/token.dart';
import 'package:finz/share/urls.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

import '../app_exceptions.dart';
import '../constants.dart';
import '../enums.dart';
import '../global.dart';

class HttpService {
  Future<String> getRequest({
    required String url,
    HttpResponseReturnType returnType = HttpResponseReturnType.body,
  }) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();
      print("Headerss: $headers");
      debugPrint("Get request\tUrl: $url");
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: headers,
      );
      String bodyResult = utf8.decode(response.bodyBytes);
      String headersResult = jsonEncode(response.headers);

      String result;
      switch (returnType) {
        case HttpResponseReturnType.body:
          result = bodyResult;
          break;
        case HttpResponseReturnType.headers:
          result = headersResult;
          break;
      }
      String updatedResult = result.replaceAll('£', '\$');
      String updatedBodyResult = bodyResult.replaceAll('£', '\$');

      print("--------------------------------------+ urll");
      print(url);
      print("--------------------------------------+ 3 request header");
      print("response: $headers");
      print("--------------------------------------+ 3 body");
      print("response ------------------: ${response.statusCode}");
      print("response: ${updatedResult}");
      print("response: ${result}");
      return _handleHttpResponse(
        // response: result,
        response: updatedResult,
        statusCode: response.statusCode,
        //bodyResult: bodyResult,
        bodyResult: updatedBodyResult,
      );
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<Uint8List> getRequestFile({required String url}) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();
      debugPrint("Get request\tUrl: $url");
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      print("------------------------------------------------- **1");
      log("response: ${response.statusCode}");
      print("------------------------------------------------- **2");
      log("response body: ${response.body}");
      print("------------------------------------------------- **3");
      log("response headers: ${response.headers}");

      _handleHttpResponse(
        response: response.body,
        statusCode: response.statusCode,
      );
      return response.bodyBytes;
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<String> deleteRequest({required String uri}) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();
      debugPrint("Delete request\tUrl: $uri");
      final http.Response response = await http.delete(
        Uri.parse(uri),
        headers: headers,
      );
      String body = utf8.decode(response.bodyBytes);

      return _handleHttpResponse(
        response: body,
        statusCode: response.statusCode,
      );
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<String> postRequest({
    required String uri,
    required Map<String, dynamic> json,
    bool isIdempotencyRequest = false,
  }) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();

      final http.Response response = await http.post(
        Uri.parse(uri),
        body: jsonEncode(json),
        headers: headers,
      );

      String body = utf8.decode(response.bodyBytes);
      await Token.setFromHeaders(response.headers);
      return _handleHttpResponse(
        response: body,
        statusCode: response.statusCode,
      );
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<String> putRequest({
    required String url,
    required Map<String, dynamic> json,
  }) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();

      debugPrint("Put request\tUrl: $url");
      log("payload: ${jsonEncode(json)}");

      final http.Response response = await http.put(
        Uri.parse(url),
        body: jsonEncode(json),
        headers: headers,
      );
      //await Token.setFromHeaders(response.headers);

      String body = utf8.decode(response.bodyBytes);

      return _handleHttpResponse(
        response: body,
        statusCode: response.statusCode,
      );
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<String> fileUpload({
    required File file,
    required Uri uri,
    String fileField = 'file',
  }) async {
    try {
      http.MultipartRequest request = http.MultipartRequest('POST', uri);

      // request.headers.addAll(await _getHeadersAllMimeType());

      http.MultipartFile picture = http.MultipartFile.fromBytes(
        fileField,
        file.readAsBytesSync(),
        filename: basename(file.path),
      );
      request.files.add(picture);

      log(
        "Post request image \tUrl: $uri\trequest fields : ${request.fields} \trequest files : ${request.files[0].filename}",
      );
      log(request.toString());
      http.StreamedResponse response = await request.send();
      Uint8List responseData = await response.stream.toBytes();
      String responseBody = String.fromCharCodes(responseData);

      return _handleHttpResponse(
        response: responseBody,
        statusCode: response.statusCode,
      );
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<Uri> getRedirectUri({
    required String uri,
    required String json,
  }) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();
      headers['Accept'] = 'application/json';

      debugPrint("Post request\tUrl: $uri ");
      log("payload: ${jsonEncode(json)}");

      var response = await Dio().post(
        uri,
        data: json,
        options: Options(
          headers: headers,
          validateStatus: (status) {
            return (status ?? 0) < 600;
          },
        ),
      );
      log('response: ${response.toString()}');
      Uri redirectUri = response.realUri;
      int? statusCode = response.statusCode;
      if (statusCode != null) {
        _handleHttpResponse(
          response: redirectUri.toString(),
          statusCode: statusCode,
        );
      } else {
        throw AppException(message: AppConstants.generalError);
      }
      return redirectUri;
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  Future<void> formDataRequest({
    required FormData formData,
    required String url,
  }) async {
    try {
      Map<String, String> headers = await getHeadersWithToken();

      print("--------------------------------------+ urll");
      print(url);

      Dio dio = Dio();
      Response res = await dio.put(
        url,
        options: Options(headers: headers, validateStatus: (status) => true),
        data: formData,
      );

      final String responseData = res.data.toString();
      int? statusCode = res.statusCode;
      if (statusCode != null) {
        print("--------------------------------------+ urll");
        print(url);
        _handleHttpResponse(response: responseData, statusCode: statusCode);
      } else {
        throw AppException(message: AppConstants.generalError);
      }
    } on SocketException {
      throw AppException(message: AppConstants.noInternet);
    } on TimeoutException {
      throw AppException(message: AppConstants.connectionTimedOut);
    }
  }

  String _handleHttpResponse({
    required String response,
    required int statusCode,
    String? bodyResult,
  }) {
    // throw SessionExpireExpection();
    debugPrint("Status code: $statusCode");
    debugPrint(' ${DateTime.now()}');
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++ response 1" );
    log("Response Bodyyy:  $response");
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++ response 2" );
    // _checkLocalSessionExpiry();
    //_startSessionTime();
    var result = {};
    try {
      result = json.decode(bodyResult ?? response);
      print("Response token: ${result['idToken']}");
    } catch (e) {
      result = {};
    }

    if (statusCode == 200 ||
        statusCode == 201 ||
        statusCode == 204 ||
        statusCode == 304) {
      print(result['data']?.toString());
      if (result['data']?.toString() == '[]') {
        throw HideErrorMessagesException();
      } else {
        return response;
      }
    } else if (statusCode == 401) {
      // UserRepository.deleteSessionId();
      // UserRepository.deleteUserId();
      //                 SessionService.handleSesionExpire(context);

      throw SessionExpireExpection();
    } else {
      String errorMessage = AppConstants.generalError;
      try {
        if (result['message'] != null) {
          errorMessage = result['message'];
        } else if (result['error'] != null) {
          errorMessage = result['error'];
        } else if (result['detail'] is Map && result['detail']['message'] != null) {
          errorMessage = result['detail']['message'];
        } else if(result['detail'] != null){
          errorMessage = result['detail'];
        } else {
          errorMessage = AppConstants.generalError;
        }

        if (errorMessage.isEmpty) {
          errorMessage = AppConstants.generalError;
        }
        throw AppException(message: errorMessage, statusCode: statusCode);
      } catch (e) {
        throw AppException(message: errorMessage, statusCode: statusCode);
      }
    }
  }

  Future<Map<String, String>> getHeadersWithToken() async {
    String token = await Token.retrieve();

    var headers = {
      'token': token,
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    log('Headers2: $headers');

    return headers;
  }

  static Future<Map<String, String>> getHeadersWithoutToken() async {
    Map<String, String> headers =
        AppUrls.usedUrl == AppUrls.prodUrl
            ? {
              'Content-Type': 'application/json',
              'x-access-key': 'e98c02e5a25abc03',
              'x-secret-key': '6ffe0c4048d0d1ff05cee5941b82deab',
            }
            : {'Content-Type': 'application/json'};

    headers = {
      ...headers,
      //'x-device-token': await FirebaseRepository().getFcmtoken() ?? '',
      'x-device-type': AppUtils.getDeviceType(),
      'x-user-agent': await UserAgentRepository.details(),
    };

    return headers;
  }

  /*_startSessionTime() {
    log('session check start');
    SessionCounterStream.handleTimerStream();
  }*/
}
