import 'package:flutter/material.dart';
import 'package:store_app/features/widgets/product/product.dart';
import 'package:store_app/core/resources/app_img.dart';

import '../widgets/card/card_widget.dart';
import 'categories_screen.dart';

class HomePage extends StatelessWidget {
  List<Color> circleColor = [
    Color(0xffedd0ff),
    Color(0xffFFE299),
    Color(0xffD3E5C4),
    Color(0xffDE736C),
  ];
  List fruitsImg = [AppImg.apple, AppImg.banana, AppImg.Avocado, AppImg.salmon];
  List<String> fruitsName = ["Red Apple", "Banana", "Avocado", "Salmon"];
  List<String> fruitsPrice = ["4.55", "5.99", "24", "50"];
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10,),
              Image.asset(AppImg.cover),
              SizedBox(height: 40,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Categories",
                      style: TextStyle(
                        color: Colors.brown,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoriesScreen()));
                    },child: Text("See all", style: TextStyle(color: Color(0xffFF5E00)))),
                  ],
                ),
              ),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: fruitsName.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Products(
                    fruitsImg: fruitsImg[index],
                    fruitsName: fruitsName[index],
                    circleColor: circleColor[index],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular Deals",
                      style: TextStyle(
                        color: Colors.brown,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("See all", style: TextStyle(color: Color(0xffFF5E00))),
                  ],
                ),
              ),
              SizedBox(height: 20,),
        
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: fruitsName.length,
                  itemBuilder: (context, index) {
                    return CardWidget(
                      fruitsImg: fruitsImg[index],
                      fruitsName: fruitsName[index],
                      fruitsPrice: fruitsPrice[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
