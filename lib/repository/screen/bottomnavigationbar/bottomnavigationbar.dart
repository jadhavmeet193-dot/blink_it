import 'package:blink_it/domain/constant/appcolors.dart';
import 'package:blink_it/repository/Uihelper/Widgets.dart';
import 'package:blink_it/repository/screen/cart/cartScreen.dart';
import 'package:blink_it/repository/screen/categories/categoriesScreen.dart';
import 'package:blink_it/repository/screen/home/homeScreen.dart';
import 'package:blink_it/repository/screen/print/printScreen.dart';
import 'package:flutter/material.dart';

class bottomNavigationBar extends StatefulWidget {
  const bottomNavigationBar({super.key});

  @override
  State<bottomNavigationBar> createState() => _bottomNavigationBarState();
}

class _bottomNavigationBarState extends State<bottomNavigationBar> {
  int currentIndex = 0;
  List<Widget> Pages = [
    homeScreen(),
    cartScreen(),
    categoriesScreen(),
    printScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BackGroundColor,
      body: IndexedStack(index: currentIndex, children: Pages),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Uihelper.CustomImg(img: 'home 1.png'),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Uihelper.CustomImg(img: 'shopping-bag 1.png'),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Uihelper.CustomImg(img: 'category 1.png'),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Uihelper.CustomImg(img: 'printer 1.png'),
            label: 'Print',
          ),
        ],
        backgroundColor: AppColors.BackGroundColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black87,
        unselectedItemColor: Colors.black87,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
