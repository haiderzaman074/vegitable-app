import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/consts/app%20color.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xffcbcbcb),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          /// Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: 'https://static.vecteezy.com/system/resources/previews/029/200/200/non_2x/mango-transparent-background-free-png.png',
              height: 80,
              width: 80,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                return Icon(Icons.broken_image,color: Colors.grey,);
              },
              placeholder: (context, url) {
                return Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 10),

          /// Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mangoes',
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '50\$ / 50gram',
                  style: GoogleFonts.lato(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  height: 30,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '50 Gram',
                          style: GoogleFonts.lato(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: yellow),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// Add Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 35,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, color: yellow, size: 20),
                const SizedBox(width: 4),
                Text('Add', style: TextStyle(color: yellow, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
