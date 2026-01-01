import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  final List<String> orderNumbers = ["345", "346", "347"];
  final List<String> orderStatuses = ["Delivered", "Cancelled", "Delivered"];
  final List<String> orderPrices = ["799", "452", "281"];
  final List<String> orderDates = ["October 26, 2014", "October 14, 2014", "October 24, 2014"];
  List<bool> isGreen = [true, false, true];


  @override
  Widget build(BuildContext context) {
    final mainColor=Color(0xffFF5E00);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: Icon(Icons.arrow_back_ios,color: mainColor,)
          ,title: Text("Orders",style: TextStyle(color: mainColor,fontSize: 24,fontWeight: FontWeight.bold),),

          bottom: TabBar(
              unselectedLabelStyle: TextStyle(fontSize: 20,color: Color(0xff6D3805),fontWeight: FontWeight.w400),
              labelStyle: TextStyle(fontSize: 20,color: mainColor,fontWeight: FontWeight.w400),
              dividerColor: Colors.grey.shade300,
              indicatorColor: mainColor,

              tabs:[
                Tab(text: "Ongoing",)
                ,Tab(text: "History",)
                ,]

          ),
        ),
        body: Column(
          children: [
            SizedBox(height: 13,),
            ListTile(
              trailing: Text("799" ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: mainColor),),
              leading: CircleAvatar(backgroundColor: mainColor,child: Icon(Icons.shopping_cart_rounded,color: Colors.white,),),
              title: Text("Order #345",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Color(0xff804F1E)),),
              subtitle: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Delivered",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Colors.green)),
                  Text("October 26,2014",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xff804F1E))),

                  SizedBox(height: 13,),

                ],

              ),
            ),
            ListTile(
              trailing: Text("452" ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: mainColor),),
              leading: CircleAvatar(backgroundColor: mainColor,child: Icon(Icons.shopping_cart_rounded,color: Colors.white,),),
              title: Text("Order #346",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Color(0xff804F1E)),),
              subtitle: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Cancelled",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Colors.red)),
                  Text("October 14,2014",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xff804F1E))),
                ],

              ),
            ),  ListTile(
              trailing: Text("281" ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: mainColor),),
              leading: CircleAvatar(backgroundColor: mainColor,child: Icon(Icons.shopping_cart_rounded,color: Colors.white,),),
              title: Text("Order #347",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18,color: Color(0xff804F1E)),),
              subtitle: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Delivered",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Colors.green)),
                  Text("October 24,2014",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 14,color: Color(0xff804F1E))),
                ],

              ),
            ),
          ],
        ),
      ),
    );
  }
}
