import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:vegitable/Provider/product%20provider.dart';
import 'package:vegitable/Screens/product%20overview/product_overview.dart';
import 'package:vegitable/Widgets/HomeScreen%20Widget/Product%20Listing.dart';
import 'package:vegitable/Widgets/HomeScreen%20Widget/drawerside.dart';

import '../consts/HomeScreen_Component.dart';
import 'Search Screen/search.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //==============================================================||
  productprovider? ProductProvider;

  @override
  void initState() {
    productprovider ProductProvider = Provider.of(context, listen: false);
    ProductProvider.FatchHerbsProductData();
    // TODO: implement initState
    super.initState();
  }

  //===============================================================||
  @override
  Widget build(BuildContext context) {
    // first call
    final productProvider = Provider.of<productprovider>(context);
    final herbsList = productProvider.getHerbsProductDataList;

    return Scaffold(
      backgroundColor: Color(0xffeae9e9),
      appBar: AppBar(
        backgroundColor: Color(0xffd6b738),
        title: Text(
          'Home',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          CircleAvatar(
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Search()),
                );
              },
              icon: Icon(Icons.search),
            ),
          ),
          const SizedBox(width: 5),
          CircleAvatar(
            child: IconButton(onPressed: () {}, icon: Icon(Icons.shop)),
          ),
          const SizedBox(width: 5),
        ],
      ),
      drawer: Drawersideer(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Container(
                height: 180,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl:
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzEUsCEnXT_9hF-lDxlfY1h99MXizviOW8ig&s',
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) =>
                              const Center(child: CircularProgressIndicator()),
                      errorWidget:
                          (context, url, error) =>
                              const Icon(Icons.broken_image),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 340,
                                  bottom: 10,
                                ),
                                child: Container(
                                  height: 40,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: Color(0xffd6b738),
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(20),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Vegi',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            blurRadius: 10,
                                            color: Colors.green.shade500,
                                            offset: Offset(2, 2),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 100,
                                  top: 10,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '30% Off',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 35,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            blurRadius: 10,
                                            color: Colors.green.shade500,
                                            offset: Offset(4, 2),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      'On all Vegetable Products',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),
              //================================================||
              //                 Herbs Seasoning
              //================================================||
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Herbs Seasonings',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'View all',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbsList.length,
                  itemBuilder: (context, index) {
                    final product = herbsList[index];
                    return SingalProduct(
                      heroTag: 'herb$index',
                      productImage: product.productImage,
                      productName: product.productName,
                      productRateWatt: '${product.productPrice} / 1kg',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => ProductOverview(
                                  heroTag: 'herb$index',
                                  image: product.productImage,
                                  name: product.productName,
                                  rate: '${product.productPrice} / 1kg',
                                ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Fresh Fruits',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'View all',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbList.length,
                  itemBuilder: (context, index) {
                    return SingalProduct(
                      heroTag: fruitImageList[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => ProductOverview(
                                  heroTag: fruitImageList[index],
                                  image: fruitImageList[index],
                                  name: fruitsList[index],
                                  rate: PriceList[index],
                                ),
                          ),
                        );
                      },
                      productImage: fruitImageList[index],
                      productName: fruitsList[index],
                      productRateWatt: PriceList[index],
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Root Vegetable',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'View all',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 250, // Adjust as needed
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: herbList.length,
                  itemBuilder: (context, index) {
                    return SingalProduct(
                      heroTag: rootVegImageList[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => ProductOverview(
                                  image: rootVegImageList[index],
                                  name: rootVegList[index],
                                  rate: PriceList[index],
                                  heroTag: rootVegImageList[index],
                                ),
                          ),
                        );
                      },
                      productImage: rootVegImageList[index],
                      productName: rootVegList[index],
                      productRateWatt: PriceList[index],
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
