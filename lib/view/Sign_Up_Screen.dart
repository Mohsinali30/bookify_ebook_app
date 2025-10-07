
import 'package:bookify_app_flutter/resorcesess/Component/rounded_buttom.dart';
import 'package:bookify_app_flutter/view_model/auth_view_model.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/utils.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  TextEditingController _emailController = TextEditingController();

  TextEditingController _passwordController = TextEditingController();

  TextEditingController _confirmPassController = TextEditingController();

  FocusNode emailfocusNode=FocusNode();

  FocusNode passfocusNode=FocusNode();

  FocusNode confirmPassword=FocusNode();

  ValueNotifier<bool> Obsecurepassword= ValueNotifier<bool>(true);

  @override
  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    emailfocusNode.dispose();
    passfocusNode.dispose();
    confirmPassword.dispose();
    Obsecurepassword.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth_viewmodel= Provider.of<Auth_ViewModel>(context);

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextFormField(
            controller: _emailController,
            focusNode: emailfocusNode,
            decoration: InputDecoration(
              hint: Text(" example@gmail.com"),
              label: Text("Email"),
              prefixIcon: Icon(Icons.alternate_email_outlined),
            ),
          ),
          SizedBox(height: 7,),
          ValueListenableBuilder(valueListenable: Obsecurepassword,
              builder: (context,value, child){
                return TextFormField(
                  controller: _passwordController,
                  focusNode: passfocusNode,
                  decoration: InputDecoration(
                    label: Text("Password"),
                    prefixIcon: Icon(Icons.lock_outline_rounded),
                    suffixIcon: InkWell(
                        onTap: (){
                          Obsecurepassword.value =!Obsecurepassword.value;
                        },
                        child: Icon(  Obsecurepassword .value?    Icons.visibility_off_outlined :Icons.visibility )),
                  ),
                  obscureText: Obsecurepassword.value,
                  onFieldSubmitted: (value){
                    FocusScope.of(context).requestFocus(confirmPassword);
                  },
                );
              }),
          SizedBox(height: 7,),
          ValueListenableBuilder(valueListenable: Obsecurepassword,
              builder: (context,value, child){
                return TextFormField(
                  controller: _confirmPassController,
                  focusNode: confirmPassword,
                  decoration: InputDecoration(
                    label: Text("Confirm Password"),
                    prefixIcon: Icon(Icons.lock_outline_rounded),
                    suffixIcon: InkWell(
                        onTap: (){
                          Obsecurepassword.value =!Obsecurepassword.value;
                        },
                        child: Icon(  Obsecurepassword .value?    Icons.visibility_off_outlined :Icons.visibility )),
                  ),
                  obscureText: Obsecurepassword.value,
                  onFieldSubmitted: (value){
                    FocusScope.of(context).requestFocus(confirmPassword);
                  },
                );
              }),

          SizedBox(height: 30,),

          RoundedButtom(title: "Sign Up", onpress: (){
            if(_emailController.text.isEmpty){
              Utils.flashbarmessage("Please enter your email.", context);
            }
            else if(_passwordController.text.length < 6){
              Utils.flashbarmessage("Password must be 6 digits !.", context);

            }
            else if(_passwordController.text.isEmpty){
              Utils.flashbarmessage("Please enter the password.", context);}
            else if (_passwordController != _confirmPassController){
              Utils.flashbarmessage("Password must be same ? try again ", context);
            }
            else{
              Map data= {
                'email': _emailController.text.toString(),
                'password': _passwordController.text.toString(),
              };
              auth_viewmodel.signupApi(data,context);
            }


          }),
          SizedBox(height: 10,),

          RichText(text: TextSpan(
              children:<TextSpan> [
                TextSpan(text: "Already have an account : "),
                TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap =(){
                        Navigator.pushNamed(context, 'Login_Screen');
                      }, text: "Login Up",style: TextStyle(color: Colors.blue)),
              ])),
        ],
      ),
    );
  }
}
