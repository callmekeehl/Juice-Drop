import 'package:flutter/material.dart';
import 'package:juice_drop/screens/detail_screen.dart';
import 'package:page_transition/page_transition.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class JuiceCard extends StatelessWidget {
  const JuiceCard({super.key, required this.color, required this.label, required this.price, required this.image});
  final Color color;
  final String label;
  final int price;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
            context,
            PageTransition(
                type: PageTransitionType.size,
              alignment: Alignment.center,
              duration: Duration(milliseconds: 400),
              child: DetailScreen(color: color, label: label, price: price, image: image,)
            )
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: AppMedia.width(context) * 0.05),
        padding: EdgeInsets.symmetric(
            horizontal: AppMedia.width(context) * 0.04,
            vertical: AppMedia.height(context) * 0.02
        ),
        height: AppMedia.height(context) * 0.35,
        width: AppMedia.width(context) * 0.55,
        decoration: BoxDecoration(
            color: color,
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.6),
                  offset: Offset(0, 5),
                  spreadRadius: 1,
                  blurRadius: 20
              )
            ],
            borderRadius: BorderRadius.circular(20)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: whiteColor, fontSize: 18, fontWeight: FontWeight.w700),),
            Text("\$${price.toString()}", style: TextStyle(color: whiteColor, fontSize: 25, fontWeight: FontWeight.w900),),
            Row(
              children: [
                Expanded(child: Container()),
                Hero(
                    tag: price,
                    child: Image.asset(image,
                      height: AppMedia.height(context) * 0.23,
                      width: AppMedia.width(context) * 0.25,
                      fit: BoxFit.cover,
                    ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
