
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Component/HomeScreen_Component.dart';
import '../../Component/app color.dart';

class Drawersideer extends StatelessWidget {
  Widget Listtil(IconData? icon,String? title){
    return ListTile(
      title: Text(title!,style: TextStyle(color: Colors.black45),),
      leading: Icon(icon,size: 32,),
    );
  }
  const Drawersideer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: yellow,
        child: ListView(
          children: [
            DrawerHeader(
                child: Column(
                  children: [
                    const SizedBox(height: 35),
                    Row(
                      children: [
                        CircleAvatar(
                            backgroundColor: Colors.white70,
                            radius: 43,
                            child: CircleAvatar(
                              backgroundColor: yellow,
                              radius: 40,
                            )),
                        const SizedBox(width: 8,),
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("WellCome Guest",style: TextStyle(
                                  fontWeight:FontWeight.w900,fontSize: 18
                              ),),
                              Container(
                                height: 30,
                                child: OutlinedButton(onPressed: (){},
                                  child: Text("Login",style: TextStyle(
                                      fontWeight:FontWeight.w900,fontSize: 18
                                  ),),),
                              )
                            ]
                        )
                      ],
                    ),
                  ],
                )
            ),
            Listtil(Icons.home, 'Home'),
            Listtil(Icons.shop_outlined, 'Review Cart'),
            Listtil(Icons.person, 'My Profile'),
            Listtil(Icons.notifications_none, 'Notification'),
            Listtil(Icons.star_border_outlined, 'Rating & Reviews'),
            Listtil(Icons.favorite_border, 'Wishlist'),
            Listtil(Icons.copy, 'Raise a Compliant'),
            Listtil(Icons.format_quote_outlined, 'FAQs'),
            Container(
              height: 350,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact Support',style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,fontSize: 16
                    )),
                    const SizedBox(height: 15,),
                    Row(
                      children: [
                        Text('Call us :\t',style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,fontSize: 14
                        )),
                        Text('+92313-xxxxxxx',style: GoogleFonts.poppins(
                            fontWeight: FontWeight.normal,fontSize: 14
                        )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('Mail us :\t',style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,fontSize: 14
                        )),
                        Text('haiderpahton@gmail.com',style: GoogleFonts.poppins(
                            fontWeight: FontWeight.normal,fontSize: 14
                        )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('version : $version',style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,fontSize: 14
                    )),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
