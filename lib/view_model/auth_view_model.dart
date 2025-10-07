

import 'package:bookify_app_flutter/models/UserModel.dart';
import 'package:bookify_app_flutter/repository/auth_repo.dart';
import 'package:bookify_app_flutter/utils/utils.dart';
import 'package:bookify_app_flutter/view_model/homeview_view_model.dart';
import 'package:bookify_app_flutter/view_model/user_viewModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

class Auth_ViewModel  with ChangeNotifier{

  final myrepo= Auth_Repository();


  Future<dynamic> loginApi(dynamic data, context)async{
   myrepo.loginApi(data).then((value){
     final userprefernces= Provider.of<UserViewModel>(context,listen: false);
     User_Model(
       token:  ['token'].toString(),
     );

     if(kDebugMode) {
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



  Future<void> signupApi(dynamic data, context)async{
    myrepo.registerApi(data).then((value){
      if(kDebugMode){
        print(value.toString());
        Utils.flashbarmessage('User Sign Up Succsessfully', context);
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