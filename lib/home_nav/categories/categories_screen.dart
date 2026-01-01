import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,

        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Categories",
          style: TextStyle(
            color: Color(0xffFF5E00),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: 343,
                height: 48,
                decoration: BoxDecoration(
                  color: Color(0xffF3F3F3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.search, color: Color(0xffa7886b)),
                    SizedBox(width: 10),
                    Text(
                      "Search",
                      style: TextStyle(
                        color: Color(0xffa7886b),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
               Column(
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Image.asset("assets/images/Group 7066.png",width: 80,),
                       Image.asset("assets/images/Group 192.png",width: 80,),
                       Image.asset("assets/images/Group 194.png",width: 80,),

                     ],

                   ),
               SizedBox(height: 15,)
               , Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,

                     children: [
                       Image.asset("assets/images/Group 196.png",width: 80,),
                       Image.asset("assets/images/Group 7063.png",width: 80,),
                       Image.asset("assets/images/ed.png",width: 80,),

                     ],
                   ), Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,

                     children: [
                       Image.asset("assets/images/Group (2).png",width: 80,),
                       Image.asset("assets/images/Frame 7064 (1).png",width: 80,),
                       Image.asset("assets/images/Group (1).png",width: 80,),

                     ],
                   ), Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,

                     children: [

                       Image.asset("assets/images/Group (3).png",width: 80,),
                       Image.asset("assets/images/Group 7065.png",width: 80,),
                       Image.asset("assets/images/Group 7066.png",width: 80,),

                     ],
                   ),

                 ],
               )
            ],

          ),
        ),
      ),
    );
  }
}
