import 'package:flutter/material.dart';

class ItemProduct extends StatelessWidget {
  final String image,title,price;

  const ItemProduct({super.key,required this.image,required this.title,required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Image.asset(
                'assets/images/$image',
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 5,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  "Rs. $price",
                  style: TextStyle(fontWeight: FontWeight.w300,color: const Color.fromARGB(255, 74, 146, 228)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}