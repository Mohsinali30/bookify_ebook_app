
import 'dart:convert';
import 'dart:io';
import 'package:bookify_app_flutter/utils/utils.dart';
import 'package:http/http.dart' as http;
import 'package:bookify_app_flutter/data/app_exceptions.dart';
import 'package:bookify_app_flutter/data/network/BaseApiServices.dart';

class NetworkApiServices extends BaseApiServices{
  @override
  Future getGetApiResponse(String url)async {
    dynamic jsonresponse;
    try
        {
          final response= await  http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
          jsonresponse= returnjsonResponse(response);
        }on SocketException {
      throw Data_Fetch_Exception('No Internet+${Utils.toastMessage('No internet Connection')}');

    }
    return jsonresponse;
  }

  dynamic returnjsonResponse(http.Response response ){
    switch(response.statusCode){
      case 200:
      dynamic responsejson= jsonDecode(response.body);
      print("data returned");
      return responsejson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw UnauthorizedRequest(response.body.toString());
      default:
        throw Data_Fetch_Exception("Error While Fetching Data + ${response.statusCode.toString()}");
    }

  }

  @override
  Future<dynamic> getpostApiResponse(String url, dynamic data) async{
    dynamic jsonresponse;
    try
    {
     http.Response response =await http.post(Uri.parse(url),
     body: data).timeout(Duration(seconds: 10));
      jsonresponse= returnjsonResponse(response);
      print('data ready for APi');
    }on SocketException {
      throw Data_Fetch_Exception('No Internet');
    }
    print(jsonresponse.toString());
    return jsonresponse;
  }



}