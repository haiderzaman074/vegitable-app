import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/Widgets/HomeScreen%20Widget/Product%20Listing.dart';
import 'package:vegitable/Widgets/HomeScreen%20Widget/drawerside.dart';

import '../Component/HomeScreen_Component.dart';
import '../Component/app color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //==============================================================||

  
  
  
  
  //===============================================================||
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffcbcbcb),
      appBar: AppBar(
        backgroundColor:Color(0xffd6b738),
        title: Text('Home',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        actions: [
          CircleAvatar(child: IconButton(onPressed: (){}, icon: Icon(Icons.search))),
          const SizedBox(width: 5,),
          CircleAvatar(child: IconButton(onPressed: (){}, icon: Icon(Icons.shop))),
          const SizedBox(width: 5,),
        ],
      ),
      drawer: Drawersideer(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Container(
                height: 180,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  image: DecorationImage(image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzEUsCEnXT_9hF-lDxlfY1h99MXizviOW8ig&s'),
                  fit: BoxFit.cover
                  ),
                   borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  children: [
                    Expanded(
                        child:Container(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 340,bottom: 10),
                            child: Container(
                              height: 40,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Color(0xffd6b738),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20)
                                )
                              ),
                              child: Center(
                                child: Text('Vegi',style: TextStyle(
                                  fontWeight: FontWeight.bold,fontSize: 18,
                                  color: Colors.white,shadows: [
                                  Shadow(
                                  blurRadius: 10,
                                  color: Colors.green.shade500,
                                  offset: const Offset(2, 2),
                                )],
                                )),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 100,top: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('30% Off',style: TextStyle(
                                  fontWeight: FontWeight.bold,fontSize: 35,
                                  color: Colors.white,shadows: [
                                  Shadow(
                                    blurRadius: 10,
                                    color: Colors.green.shade500,
                                    offset: const Offset(4, 2),
                                  )],
                                )),
                                Text('On all Vegetable Products',style: TextStyle(
                                  fontWeight: FontWeight.bold,fontSize: 18,
                                  color: Colors.white,
                                )),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 15,),
              //================================================||
              //                 Herbs Seasoning
              //================================================||
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Herbs Seasonings',style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,fontSize: 16,
                  )),
                  Text('View all',style: TextStyle(
                    fontWeight: FontWeight.normal,fontSize: 16,
                    color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbList.length,
                  itemBuilder: (context, index) {
                    return SingalProduct(
                      onTap: () {
                        print('Tapped on ${herbList[index]}');
                      },
                      productImage: herbImageList[index],
                      productName: herbList[index],
                    );
                  },
                ),
              ),
              const SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Fresh Fruits',style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,fontSize: 16,
                  )),
                  Text('View all',style: TextStyle(
                      fontWeight: FontWeight.normal,fontSize: 16,
                      color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbList.length,
                  itemBuilder: (context, index) {
                    return SingalProduct(
                      onTap: () {
                        print('Tapped on ${fruitsList[index]}');
                      },
                      productImage: fruitImageList[index],
                      productName: fruitsList[index],
                    );
                  },
                ),
              ),
              const SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Root Vegetable',style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,fontSize: 16,
                  ),),
                  Text('View all',style: TextStyle(
                      fontWeight: FontWeight.normal,fontSize: 16,
                      color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbList.length,
                  itemBuilder: (context, index) {
                    return SingalProduct(
                      onTap: () {
                        print('Tapped on ${rootVegList[index]}');
                      },
                      productImage: rootVegImageList[index],
                      productName: rootVegList[index],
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
