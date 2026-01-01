import 'package:flutter/material.dart';
import 'package:store_app/core/resources/app_colors.dart';

import '../../../features/widgets/custumed_item_widget/CustomCartItem.dart';

class CartPage extends StatelessWidget {
   final bool ShowBackButton;
  List<String> fruitsImg = [
    "assets/images/apple.png",
    "assets/images/banana2.png",
    "assets/images/Avocado.png",
    "assets/images/salmon.png",
  ];

  List<String> fruitsName = ["Red Apple", "Banana", "Avocado", "Salmon"];

  List<String> fruitsPrice = ["4.55", "5.99", "24", "50"];

   CartPage({super.key, this.ShowBackButton=false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: AppBar(
        leading: ShowBackButton ? Icon(Icons.arrow_back_ios, color: AppColors.mainColor) : SizedBox.shrink(),
        title: Text(
          "Cart",
          style: TextStyle(
            color: AppColors.mainColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xffffffff),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: fruitsPrice.length,
              itemBuilder: (context, index) => CartItem(
                fruitsImg: fruitsImg[index],
                fruitsName: fruitsName[index],
                fruitsPrice: fruitsPrice[index],),
            ),
          ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xffFF5E00),
          minimumSize: Size(double.infinity, 50),
          ),
          child: Text(
          "Checkout",
          style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 15,
          ),
          ),
          ),
        ),
    ],
      ),

    );

  }
}
