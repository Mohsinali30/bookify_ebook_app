
import 'package:flutter/material.dart';


class RoundedButtom extends StatelessWidget {
  final String title;
  final bool loading;
  final VoidCallback onpress;

   RoundedButtom({required this.title,this.loading=false, required this.onpress});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpress,
      child: Container(
        height: 45,
         width: 200,
         decoration: BoxDecoration(
       color: Colors.blueAccent,
       borderRadius: BorderRadius.circular(37),
         ),
        child:loading ? CircularProgressIndicator() : Center(child: Text(title,style: TextStyle(color: Colors.white,fontWeight: FontWeight.normal),)),

      ),
    );
  }
}
