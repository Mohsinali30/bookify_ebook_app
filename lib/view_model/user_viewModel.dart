
import 'package:bookify_app_flutter/models/UserModel.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class  UserViewModel with ChangeNotifier{


  Future<bool> Saveuser(User_Model user) async{

    final SharedPreferences saveuser= await SharedPreferences.getInstance();
   saveuser.setString('token', user.token.toString());
   notifyListeners();
    return true;
}


Future<User_Model>  getuser()async{

  final SharedPreferences saveuser= await SharedPreferences.getInstance();
 final String?  token = saveuser.getString('token');

return User_Model(token: token.toString());

}

Future<bool> reomveuser()async{
  final SharedPreferences saveuser= await SharedPreferences.getInstance();
  saveuser.remove('token'.toString());
  return  true;


}

}