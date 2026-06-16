import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/consts/app%20color.dart';

import '../../Widgets/HomeScreen Widget/reviewcartproduct.dart';

class ReviewCart extends StatefulWidget {
  const ReviewCart({super.key});

  @override
  State<ReviewCart> createState() => _ReviewCartState();
}

class _ReviewCartState extends State<ReviewCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffcbcbcb),
      appBar: AppBar(
        backgroundColor: yellow,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text('Review Cart',style: GoogleFonts.lato(
          fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold
        )),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          ReviewCartProduct(),
          ReviewCartProduct(),
          ReviewCartProduct()
        ],
      ),
    );
  }
}
