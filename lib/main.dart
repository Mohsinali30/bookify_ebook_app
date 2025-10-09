import 'package:bookify_app_flutter/view/Home_Screen/home_explore_screen.dart';
import 'package:bookify_app_flutter/view/Sign_Up_Screen.dart';
import 'package:bookify_app_flutter/view/SplashScreen/splash_screen.dart';
import 'package:bookify_app_flutter/view/collection_screen.dart';
import 'package:bookify_app_flutter/view/login_screen.dart';
import 'package:bookify_app_flutter/view_model/auth_view_model.dart';
import 'package:bookify_app_flutter/view_model/homeview_view_model.dart';
import 'package:bookify_app_flutter/view_model/user_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=> Auth_ViewModel()),
      ChangeNotifierProvider(create: (_)=>UserViewModel() ),

    ],
    child: MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: 'HomeAndExplore_Screen',
      routes: {
        'Splash_Screen' : (context) => SplashScreen(),
        'HomeAndExplore_Screen' : (context) => HomeExploreScreen(),
        'Collection_Screen'  :(context)=> CollectionScreen(),
        'Login_Screen' :  (context) => LoginScreen(),
        'SignUp_Screen' : (context) => SignUpScreen(),

      },
    ),
    );



  }
}

