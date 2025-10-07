import 'package:bookify_app_flutter/view_model/homeview_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/response/status.dart';
import '../../view_model/buttom_Nav_bar.dart';

class HomeExploreScreen extends StatefulWidget {
  const HomeExploreScreen({super.key});

  @override
  State<HomeExploreScreen> createState() => _HomeExploreScreenState();
}

class _HomeExploreScreenState extends State<HomeExploreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text("Bookify",style:TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
        centerTitle: true,
        leading: Drawer(
          child: Icon(Icons.drag_handle_outlined),
          backgroundColor: Colors.white,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),
      body:ChangeNotifierProvider<HomeViewViewModel>(
             create : (BuildContext context) =>HomeViewViewModel(),
        child: Consumer<HomeViewViewModel>(builder: (context,value,child){
             switch(value.booklist.status!){
          case Status.Loading:
            return Center(child: CircularProgressIndicator());
          case Status.Error:
            return Text(value.booklist.message.toString());
          case Status.Successful:
            return
              Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(onPressed: (){}, child: Text("Recomended",style: TextStyle(color: Colors.black),)),
                        ElevatedButton(onPressed: (){}, child: Text("Best Seller",style: TextStyle(color: Colors.black),)),
                        ElevatedButton(onPressed: (){}, child: Text("New Release",style: TextStyle(color: Colors.black),)),
                      ],
                    ),
                    SizedBox(height: 23,),
                    Flexible(
                      child: GridView.builder(
                          itemCount: value.booklist.data!.results!.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2),
                          itemBuilder: (BuildContext context, index){
                            return
                              Column(
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      height: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child:
                                      Image.network(
                                          fit: BoxFit.contain,
                                          value.booklist.data!.results![index].formats!.imagejpeg ?? '' )


                                      ),
                                    ),

                                  SizedBox(height: 3,),
                                  Text("Book Title",style: TextStyle(fontWeight: FontWeight.bold,fontStyle: FontStyle.normal,color: Colors.black),),
                                  Text("Auther Name",style: TextStyle(fontWeight: FontWeight.w100,fontStyle: FontStyle.normal,color: Colors.black),),
                                  SizedBox(height: 26,),
                                ],
                              );
                          }
                      ),

                    ),
                    CustomButtomNavBar(currentindex: 0),
                  ]
              );
        }

        }),
        
      )


    );
  }
}
