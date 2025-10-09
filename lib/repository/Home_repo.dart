



import 'package:bookify_app_flutter/models/Books_Model.dart';
import 'package:bookify_app_flutter/models/MoviesModel.dart';
import 'package:flutter/material.dart';

import '../data/network/BaseApiServices.dart';
import '../data/network/NetworkApiServices.dart';
import '../resorcesess/app_url.dart';


class HomeRespository {

  BaseApiServices _apiServices = NetworkApiServices();

  Future<MoviesModel> FetchMoviesList()async{

    try{
      dynamic respnse = await _apiServices.getGetApiResponse(APPUrl.Movieslisturl);
      print("data recived for APi " );
      return respnse=MoviesModel.fromJson(respnse);
    }catch(e){
      throw e;
    }}


}