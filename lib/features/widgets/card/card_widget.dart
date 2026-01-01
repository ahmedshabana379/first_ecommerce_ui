import 'package:flutter/material.dart';

import '../../../resources/app_colors.dart';
import '../../../resources/app_img.dart';
class CardWidget extends StatelessWidget {
  final String fruitsImg;
  final String fruitsName;
  final String fruitsPrice;
  const CardWidget ({super.key, required this.fruitsImg, required this.fruitsName, required this.fruitsPrice});

  @override
  Widget build(BuildContext context) {
    return  Container(

    margin: const EdgeInsets.all(10),
    decoration: BoxDecoration(
    color: Colors.white,
    boxShadow: [
    BoxShadow(
    color: Colors.black.withOpacity(0.1),
    spreadRadius: 4,
    blurRadius: 8,
    offset: const Offset(0, 4),
    ),
    ],

    borderRadius: BorderRadius.all(Radius.circular(40))),
    // height: 180,
    width: 150,
    child: Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Expanded(child: Center(child: Padding(
padding: const EdgeInsets.symmetric(vertical: 8),
child: Image.asset(fruitsImg),
))),
Text(fruitsName,style: TextStyle(color:AppColors.mainColor,fontSize: 16,fontWeight: FontWeight.bold ),),
Text("1 Kg",style: TextStyle(color: Color(0xff929292),fontSize: 12),),
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text("\$$fruitsPrice ",style: TextStyle(fontSize: 20,color: AppColors.mainColor,fontWeight: FontWeight.bold),),
CircleAvatar(
backgroundColor: Colors.green,
child: Text("+"),
)
],
)
],),
),
);
  }
}
