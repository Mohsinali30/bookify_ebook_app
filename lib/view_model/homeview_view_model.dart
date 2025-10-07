

import 'package:bookify_app_flutter/data/response/api_response.dart';
import 'package:bookify_app_flutter/models/Books_Model.dart';
import 'package:bookify_app_flutter/repository/Home_repo.dart';
import 'package:flutter/cupertino.dart';

class HomeViewViewModel with ChangeNotifier{

  ApiResponse<BooksModel> booklist = ApiResponse.loading();

  setBookslist( ApiResponse<BooksModel>  response){
    booklist = response;
    notifyListeners();
  }

  final myrepo = HomeRespository();
  
   Future< void> fetchmovieslistAPi()async{
     setBookslist(ApiResponse.loading());
     myrepo.FetchMoviesList().then((value){
       setBookslist(ApiResponse.Success(value));
     }).onError((error,stackTrace){
       setBookslist(ApiResponse.Error(error.toString()));
     });
     
   }



}