import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/Widgets/HomeScreen%20Widget/search_item.dart';
import 'package:vegitable/consts/app%20color.dart';

class Search extends StatefulWidget {
  // TextEditingController SearchItemController=TextEditingController();
  Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffcbcbcb),
      appBar: AppBar(
        iconTheme: IconThemeData(
            color: Colors.white
        ),
        title: Text('Search Item',style: GoogleFonts.lato(
            fontWeight: FontWeight.bold,fontSize: 18,
            color: Colors.white
        ),),
        centerTitle: true,
        backgroundColor: yellow,
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text('Items',style: GoogleFonts.poppins(fontWeight: FontWeight.w800,
                fontSize: 18,color: Colors.black),),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15,left: 8,right: 8),
            child: Container(
              height: 60,
              child: TextField(
                // controller: SearchController(),
                decoration: InputDecoration(
                    hintText: 'Search for items in store',
                    hintStyle: GoogleFonts.lato(
                        fontSize: 16,fontWeight: FontWeight.normal
                    ),
                    suffixIcon : Icon(Icons.search,color: Colors.grey,),
                    fillColor: Color(0xffcbcbcb),
                    filled: true,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: yellow,
                        )
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black45,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    )
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SearchItem(),
          SearchItem(),
          SearchItem(),
          SearchItem(),
          SearchItem(),
          SearchItem(),
          SearchItem(),
          SearchItem(),
        ],
      ),
    );
  }
}
