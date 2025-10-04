

import 'package:bookify_app_flutter/repository/auth_repo.dart';
import 'package:bookify_app_flutter/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

class Auth_ViewModel  with ChangeNotifier{

  final myrepo= Auth_Repository();


  Future<void> loginApi(dynamic data, context)async{
   myrepo.loginApi(data).then((value){
     if(kDebugMode){
       print(value.toString());
       Utils.flashbarmessage('User Login Succsessfully', context);
       Navigator.pushNamed(context, 'HomeAndExplore_Screen');
     }
   }).onError((error,StackTrace){
     //this will only print in debug mode this kdebug comes from foundation package
     if(kDebugMode){
       print(error.toString());
       Utils.flashbarmessage(error.toString(), context);
     }
   });
  }






}