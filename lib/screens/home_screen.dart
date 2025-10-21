import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juice_drop/constants/colors.dart';
import 'package:juice_drop/utils/screen_size.dart';
import 'package:juice_drop/widgets/fruit_widget.dart';
import 'package:juice_drop/widgets/juice_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Juice LIST
    List<JuiceCard> jcList = [
      JuiceCard(color: orangeColor, label: "Tasty Orange", price: 15, image: "assets/images/orange.png"),
      JuiceCard(color: waterMelon, label: "Tasty Watermelon", price: 13, image: "assets/images/watermelon.png"),
      JuiceCard(color: kiwiColor, label: "Tasty Kiwi", price: 20, image: "assets/images/kiwi.png"),
      JuiceCard(color: yellowColor, label: "Tasty Banana", price: 11, image: "assets/images/banana.png"),
      JuiceCard(color: strawBerry, label: "Tasty StrawBerry", price: 22, image: "assets/images/strawberry.png"),
      JuiceCard(color: lemonColor, label: "Tasty Lemon", price: 14, image: "assets/images/lemon.png"),


    ];

    // FRUIT LIST
    List<FruitWidget> fList = [
      FruitWidget(label: "Watermelon", icon: "assets/icons/watermelon.svg", color: waterMelon),
      FruitWidget(label: "Lemon", icon: "assets/icons/lemon.svg", color: lemonColor),
      FruitWidget(label: "Strawberry", icon: "assets/icons/strawberry.svg", color: strawBerry),
      FruitWidget(label: "Kiwi", icon: "assets/icons/kiwi.svg", color: kiwiColor),
      FruitWidget(label: "Banana", icon: "assets/icons/banane.svg", color: yellowColor),
      FruitWidget(label: "Orange", icon: "assets/icons/orange.svg", color: orangeColor)


    ];
    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppMedia.width(context) * 0.02
          ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppMedia.height(context) * 0.08,),

            // APPBAR
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/icons/menu.svg", height: 45,),
                SizedBox(width: AppMedia.width(context) * 0.05,),
                Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                            color: Colors.grey.withOpacity(0.3)
                        )
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: whiteColor,
                          hintText: "Search",
                          hintStyle: TextStyle(color: Colors.grey),
                          suffixIcon: Container(
                            padding: EdgeInsets.all(12),
                            child: SvgPicture.asset("assets/icons/search.svg", color: Colors.grey,),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey.withOpacity(0.3),
                              style: BorderStyle.none
                            ),
                            borderRadius: BorderRadius.circular(50),
                          )
                        ),
                      ),
                    )
                ),
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.04,),
            Text("Hello", style: TextStyle(color: Colors.grey, fontSize: 20),),
            // Profile ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tammy Hawkins", style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),),
                // Profile Container
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(image: AssetImage("assets/images/profile.jpeg"), fit: BoxFit.cover)
                  ),
                )
              ],
            ),
            SizedBox(height: AppMedia.height(context) * 0.03,),
            Text("Most Popular", style: TextStyle(fontSize: 20),),
            SizedBox(height: AppMedia.height(context) * 0.03,),
            // JUICE Scroll
            SizedBox(
              height: AppMedia.height(context) * 0.36,
              width: AppMedia.width(context),
              child: ListView.builder(
                itemCount: jcList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index){
                    return jcList[index];
                  }
              ),
            ),
            SizedBox(height: AppMedia.height(context) * 0.03,),
            Text("Category", style: TextStyle(fontSize: 20),),
            SizedBox(height: AppMedia.height(context) * 0.03,),
            // FRUIT SCROLL
            SizedBox(
              height: AppMedia.height(context) * 0.11,
              width: AppMedia.width(context),
              child: ListView.builder(
                  itemCount: fList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index){
                    return fList[index];
                  }
              ),
            )
          ],
        ),
      ),
    );
  }
}
