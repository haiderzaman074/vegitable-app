import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Component/HomeScreen_Component.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
             GestureDetector(
               onTap: (){},
               child: Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text('Logout',style: TextStyle(
                       fontSize: 18,fontWeight: FontWeight.bold,
                     ),),
                     Icon(Icons.logout,color: Colors.grey.shade500,)
                   ],
                 ),
               ),
             )
            ],
          ),
        ),
      ),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Herbs Seasonings',style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 18,
                  ),),
                  Text('View all',style: TextStyle(
                    fontWeight: FontWeight.normal,fontSize: 16,
                    color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: textList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 180,
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.network(
                                herbImageList[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: SizedBox(
                                        height: 30,
                                        width: 30,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  herbList[index],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 2),
                                 Text(
                                  PriceList[index],
                                  style: TextStyle(color: Colors.grey),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('50g', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.keyboard_arrow_down, color: Colors.yellowAccent, size: 16),
                                          )
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 35,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.remove, color: Colors.yellowAccent, size: 16),
                                          ),
                                          const Text('1', style: TextStyle(color: Colors.black, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.add, color: Colors.yellowAccent, size: 16),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Fresh Fruits',style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 18,
                  ),),
                  Text('View all',style: TextStyle(
                      fontWeight: FontWeight.normal,fontSize: 16,
                      color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: fruitsList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 180,
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.network(
                                fruitImageList[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: SizedBox(
                                        height: 30,
                                        width: 30,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fruitsList[index],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 2),
                               Text(
                                  PriceList[index],
                                  style: TextStyle(color: Colors.grey),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('50g', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.keyboard_arrow_down, color: Colors.yellowAccent, size: 16),
                                          )
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 35,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.remove, color: Colors.yellowAccent, size: 16),
                                          ),
                                          const Text('1', style: TextStyle(color: Colors.black, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.add, color: Colors.yellowAccent, size: 16),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Root Vegetable',style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 18,
                  ),),
                  Text('View all',style: TextStyle(
                      fontWeight: FontWeight.normal,fontSize: 16,
                      color: Colors.grey
                  ),)
                ],
              ),
              const SizedBox(height: 10,),
              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: fruitsList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 180,
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.network(
                                rootVegImageList[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: SizedBox(
                                        height: 30,
                                        width: 30,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey.shade200,
                                    child: const Center(
                                      child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rootVegList[index],
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  PriceList[index],
                                  style: TextStyle(color: Colors.grey),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('50g', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.keyboard_arrow_down, color: Colors.yellowAccent, size: 16),
                                          )
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 35,
                                      width: 80,
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: Colors.grey),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.remove, color: Colors.yellowAccent, size: 16),
                                          ),
                                          const Text('1', style: TextStyle(color: Colors.black, fontSize: 12)),
                                          GestureDetector(
                                            onTap: () {},
                                            child: const Icon(Icons.add, color: Colors.yellowAccent, size: 16),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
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
