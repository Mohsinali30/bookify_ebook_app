import 'package:bookify_app_flutter/view_model/user_viewModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
class ProfileScreen extends StatefulWidget {
   ProfileScreen({super.key});


  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
final  TextEditingController _nameController= TextEditingController();
final  TextEditingController _usernameController= TextEditingController();
class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final userpref =Provider.of<UserViewModel>(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: CircleAvatar(
            backgroundImage: AssetImage('assests/images/profileimage.png'),
            maxRadius: 70,

          ),
        ),

        SizedBox(height: 40,),
        TextFormField(
          controller: _usernameController,
          decoration: InputDecoration(
            hintText: "Enter your Name",
            labelText: "name",
            prefixIcon: Icon(CupertinoIcons.profile_circled, color: Colors.black),
            filled: true,
            fillColor: Colors.blue.shade50,

            // Border styles
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.green, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        SizedBox(height: 10,),
        TextFormField(
          controller: _usernameController,
          decoration: InputDecoration(
            hintText: "Enter your User Name",
            labelText: "@username",
            prefixIcon: Icon(CupertinoIcons.profile_circled, color: Colors.black),
            filled: true,
            fillColor: Colors.blue.shade50,

            // Border styles
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.green, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        SizedBox(height: 10,),
        ToggleSwitch(
          minWidth: 90.0,
          initialLabelIndex: 1,
          cornerRadius: 20.0,
          activeFgColor: Colors.white,
          inactiveBgColor: Colors.grey,
          inactiveFgColor: Colors.white,
          totalSwitches: 2,
          labels: ['Male', 'Female'],
          icons: [FontAwesomeIcons.mars, FontAwesomeIcons.venus],
          activeBgColors: [[Colors.white],[Colors.white]],
          onToggle: (index) {
            //print('switched to: $index');
          },
        ),

        SizedBox(height: 30,),

        InkWell(
          onTap: (){
            Navigator.pushNamed(context, 'HomeExploreScreen');
          },
          child: Container(width: 150,
          height: 300,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(45),
          color: Colors.black,

          )

              ,
          ),
        ),
        SizedBox(height: 30,),

        InkWell(
          onTap: (){
             userpref.reomveuser().then((value){
            Navigator.pushNamed(context, 'Login_Screen');});
          },
          child: Container(width: 150,
            height: 300,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(45),
              color: Colors.black,

            )

            ,
          ),
        ),


      ],
    );
  }
}
