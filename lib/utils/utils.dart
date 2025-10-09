import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_helper.dart';
import 'package:another_flushbar/flushbar_route.dart';
class Utils{



  static  double avgrating(List<int> rating){
   var avgRat=0;

    for (int i=0; i<rating.length;i++){
      avgRat = avgRat+rating[i];
    }
   return double.parse((avgRat/rating.length).toStringAsFixed(1));

  }



 static toastMessage(String message){
    Fluttertoast.showToast(msg: message);
  }

   static void flashbarmessage(String message , BuildContext context)
   {
     showFlushbar(context: context,
     flushbar:Flushbar(
       forwardAnimationCurve:Curves.decelerate,
       padding: EdgeInsets.all(15),
       message: message,
       duration: Duration(seconds: 3),
       borderRadius: BorderRadius.circular(9),
       flushbarPosition: FlushbarPosition.TOP,
       backgroundColor:Colors.blueAccent, icon: Icon(Icons.error_outline,color: Colors.white),
    ));

}

static  snakbarr(String message, BuildContext context){
 return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
   content: Text("message"),
   backgroundColor: Colors.black,
 ));

 }
}

