import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juice_drop/constants/colors.dart';
import 'package:juice_drop/utils/screen_size.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.color, required this.label, required this.price, required this.image});
  final Color color;
  final String label;
  final int price;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: Column(
        children: [
          // Colored Container
          Container(
            height: AppMedia.height(context) * 0.55,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)
              ),
            ),
            child: Column(
              children: [
                SafeArea(
                    child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20
                        ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back Button
                          GestureDetector(
                            onTap: ()=> Navigator.pop(context),
                            child: SvgPicture.asset("assets/icons/back.svg", color: whiteColor, height: 30,),
                          ),

                          // Favorite Button
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: whiteColor.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(15)
                            ),
                            child: Center(
                              child: Icon(Icons.favorite, color: whiteColor, size: 30,),
                            ),
                          )
                        ],
                      ),
                    )
                ),
                // Juice bottle
                Hero(
                    tag: price,
                    child: Image.asset(image, height: AppMedia.height(context) * 0.34,)

                )
              ],
            ),
          ),

          // Content Container
          Flexible(
              child: Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                    Text("\$${price.toString()}", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                    Text("Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata",
                    style: TextStyle(fontSize: 16),
                    ),
                    // Add to cart Button
                    Center(
                      child: Container(
                        height: AppMedia.height(context) * 0.06,
                        width: AppMedia.width(context) * 0.5,
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(50)
                        ),
                        child: Center(
                          child: Text("Add to cart", style: TextStyle(color: whiteColor, fontSize: 16, fontWeight: FontWeight.bold),),
                        ),
                      ),
                    )
                  ],
                ),
              )
          )
        ],
      ),
    );
  }
}
