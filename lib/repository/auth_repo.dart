

import 'package:bookify_app_flutter/data/network/BaseApiServices.dart';
import 'package:bookify_app_flutter/data/network/NetworkApiServices.dart';
import 'package:bookify_app_flutter/resorcesess/app_url.dart';

class Auth_Repository{

BaseApiServices _apiServices = NetworkApiServices();

Future<dynamic> loginApi(dynamic data)async{

  try{
     dynamic respnse = await  _apiServices.getpostApiResponse(APPUrl.loginUrl, data);
     print("data recived for APi");
     return respnse;
  }catch(e){
    throw e;
  }}

  Future<dynamic> registerApi(dynamic data)async{

    try{
      dynamic respnse =_apiServices.getpostApiResponse(APPUrl.registrationUrl, data);
      return respnse;
    }catch(e){
      throw e;
    }

}
}
