import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/consts/app%20color.dart';

class ReviewCartProduct extends StatelessWidget {
  const ReviewCartProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xffcbcbcb)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl:
              'https://static.vecteezy.com/system/resources/thumbnails/026/795/003/small/mango-fruit-tropical-transparent-png.png'
              ,
              height: 80,
              width: 80,
              fit: BoxFit.cover,
              placeholder: (context, url) => Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
              errorWidget: (context, url, error) => Icon(Icons.broken_image),
            ),
          ),

          const SizedBox(width: 12),

          /// Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Product Name',
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '50\$ / 50 Gram',
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '50 Gram',
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          /// Quantity + Delete
          Column(
            children: [
              IconButton(
                onPressed: () {
                  // Handle delete
                },
                icon: const Icon(Icons.delete_outline, color: Colors.grey),
              ),
              SizedBox(
                height: 30,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: yellow),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                  onPressed: () {
                    // Handle quantity change
                  },
                  child: Row(
                    children: [
                      Icon(Icons.remove, color: yellow, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '1',
                        style: TextStyle(color: yellow, fontSize: 14),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.add, color: yellow, size: 16),
                    ],
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
