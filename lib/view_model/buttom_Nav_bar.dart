

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_icons/cupertino_icons.dart';

class CustomButtomNavBar extends StatelessWidget {
  int currentindex;
   CustomButtomNavBar({super.key,required this.currentindex});

  void Selectedindex(BuildContext context,index)
  {
    if(index==0){
      Navigator.pushNamed(context, 'HomeAndExplore_Screen');
    }
    else if (index==1){
  Navigator.pushNamed(context, 'Collection_Screen');
  }
    else{
  Navigator.pushNamed(context, '');
  }
  }


  @override
  Widget build(BuildContext context) {
    return
      BottomNavigationBar(
       currentIndex:currentindex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        iconSize: 14,
        selectedFontSize: 24,
        showSelectedLabels: true,
        onTap: (currentindex){
         Selectedindex(context, currentindex);
        },
        items: [
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.book),label: 'Explore'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.bookmark),label: 'Collection'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled),label: 'Profile'),
    ]);
  }




}
