import 'package:flutter/material.dart';

class ItemCategories extends StatelessWidget {
  final String title,icon;
  final Color color;

  const ItemCategories({super.key,required this.icon,required this.title,required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        spacing: 5,
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle
            ),
            child: Image.asset("assets/icons/$icon",color: Colors.white),
          ),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w100),
          )
        ],
      ),
    );
  }
}