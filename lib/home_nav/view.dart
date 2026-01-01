import 'package:flutter/material.dart';
import 'package:store_app/features/screens/cart/only_cart.dart';
import 'package:store_app/core/resources/app_colors.dart';

import '../features/screens/Profile_screen.dart';
import '../features/screens/cart/cart_page.dart';
import '../features/screens/categories_screen.dart';
import '../features/screens/home.dart';
import '../features/screens/orders_screen.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  List<Widget> screens = [
    HomePage(),
    CategoriesScreen(),
    CartPage(),
    OrdersScreen(),
    ProfileScreen(),
  ];
  int currentIndex=0;
  List<String> fruitsImg = [
    "assets/images/apple.png",
    "assets/images/banana2.png",
    "assets/images/Avocado.png",
    "assets/images/salmon.png",
  ];

  List<String> fruitsName = ["Red Apple", "Banana", "Avocado", "Salmon"];

  List<String> fruitsPrice = ["4.55", "5.99", "24", "50"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      // appBar: AppBar(
      //   title: Text(
      //     "Cart",
      //     style: TextStyle(
      //       color: AppColors.mainColor,
      //       fontSize: 24,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      //   centerTitle: true,
      //   backgroundColor: Color(0xffffffff),
      //   leading: Icon(Icons.arrow_back_ios, color: AppColors.mainColor),
      // ),
      // body: ListView.builder(
      //   itemCount: fruitsPrice.length,
      //   itemBuilder: (context, index) => CartItem(
      //     fruitsImg: fruitsImg[index],
      //     fruitsName: fruitsName[index],
      //     fruitsPrice: fruitsPrice[index],
      //   ),
      // ),
      body: screens[currentIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Container(
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, -3),
                  ),
                ],
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal:2),
                child: BottomNavigationBar(
                  elevation: 0,
                  currentIndex: currentIndex,
                  onTap: (value) {
                    setState(() {
                      currentIndex=value;
                    });
                  },
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.white,
                  selectedItemColor: AppColors.mainColor,
                  selectedFontSize: 16,
                  unselectedFontSize: 12,
                  unselectedItemColor: Color(0xff6D3805),

                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: "Shop",
                    ), BottomNavigationBarItem(
                      icon: Icon(Icons.search),
                      label: "Explore",
                    ), BottomNavigationBarItem(
                      icon: Icon(Icons.shopping_cart),
                      label: "Cart",
                    ), BottomNavigationBarItem(
                      icon: Icon(Icons.star_outlined),
                      label: "Orders",
                    ), BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: "Account",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
