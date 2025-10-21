import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juice_drop/utils/screen_size.dart';

import '../constants/colors.dart';

class FruitWidget extends StatelessWidget {
  const FruitWidget({super.key, required this.label, required this.icon, required this.color});
  final String label;
  final String icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: AppMedia.width(context) * 0.06
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            height: 70,
            width: 70,
            decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle
            ),
            child: SvgPicture.asset(icon, color: whiteColor,),
          ),
          Text(label, style: TextStyle(color: color, fontSize: 17),)
        ],
      ),
    );
  }
}
