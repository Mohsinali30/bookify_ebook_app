



import 'package:bookify_app_flutter/models/Books_Model.dart';
import 'package:flutter/material.dart';

import '../data/network/BaseApiServices.dart';
import '../data/network/NetworkApiServices.dart';
import '../resorcesess/app_url.dart';


class HomeRespository {

  BaseApiServices _apiServices = NetworkApiServices();

  Future<BooksModel> FetchMoviesList()async{

    try{
      dynamic respnse = await  _apiServices.getGetApiResponse(APPUrl.Listofbooks);
      print("data recived for APi");
      return respnse=BooksModel.fromJson(respnse);
    }catch(e){
      throw e;
    }}


}