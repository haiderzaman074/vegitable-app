import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vegitable/consts/app%20color.dart';

class Myprofile extends StatelessWidget {
  const Myprofile({super.key});

  Widget buildListTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(
        title,
        style: GoogleFonts.lato(
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
      onTap: () {
        // Handle tap
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: yellow,
      drawer: const Drawer(),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: yellow,
        title: Text(
          'My Profile',
          style: GoogleFonts.lato(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: screenHeight / 4,
              color: yellow,
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: screenHeight/1.3,
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 70, left: 16, right: 16, bottom: 16),
                  decoration: const BoxDecoration(
                    color: Color(0xffcbcbcb),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 100), // Space for avatar
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your Name',
                                  style: GoogleFonts.lato(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'your.email@example.com',
                                  style: GoogleFonts.lato(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: yellow,
                            child: const Icon(
                              Icons.edit,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      buildListTile(Icons.shopping_bag_outlined, 'My Orders'),
                      buildListTile(Icons.location_on_outlined, 'My Delivery Address'),
                      buildListTile(Icons.person_add_alt_1_outlined, 'Refer A Friend'),
                      buildListTile(Icons.article_outlined, 'Terms & Conditions'),
                      buildListTile(Icons.privacy_tip_outlined, 'Privacy Policy'),
                      buildListTile(Icons.info_outline, 'About Us'),
                      buildListTile(Icons.logout, 'Log Out'),
                    ],
                  ),
                ),
                Positioned(
                  top: -50,
                  left: 16,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: yellow,
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage: const CachedNetworkImageProvider(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsynwv-5qtogtOwJbIjaPFJUmHpzhxgqIAug&s',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
