import 'package:bookify_app_flutter/view_model/buttom_Nav_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
            child: ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
                return   Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                  child:
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Row(
                      children: [

                           Image(
                             width: 100,
                               height: 300,
                               image: AssetImage('assets/images/thinkandgrow.png',)),
                        SizedBox(width: 20,),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text("Book name"), Text("Author Name ")],),
                        ),
                        SizedBox(width: 150,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [   Icon(CupertinoIcons.delete),
                          const SizedBox(height: 27),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                            ),
                            onPressed: () {},
                            child: Text(
                              "View",
                              style: TextStyle(color: Colors.white),
                            ),
                          )
                        ],
                          ),
                      ],
                    ),
                  ),
                );

              },
            ),
          ),
          CustomButtomNavBar(currentindex: 1),
        ],
      ),
    );
  }
}
