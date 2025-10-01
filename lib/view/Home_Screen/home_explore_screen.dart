import 'package:flutter/material.dart';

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
      body: Column(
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
              itemCount: 100,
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
                      child: Image(image:AssetImage('assets/images/thinkandgrow.png'),
                      fit: BoxFit.contain,
                      ),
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
        ],
      ),
    );
  }
}
