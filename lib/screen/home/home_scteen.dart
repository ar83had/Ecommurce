import 'dart:convert';

import 'package:ecommerce/screen/home/widgets/item_banner.dart';
import 'package:ecommerce/screen/home/widgets/item_categories.dart';
import 'package:ecommerce/screen/home/widgets/item_product.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? dotsIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: Padding(
          padding: const EdgeInsetsGeometry.all(10),
          child: Image.asset('assets/images/mainLogo.png'),
        ),
        title: Text("Searchfy"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Badge(
              child: Icon(Icons.notifications,size: 25,),
            ),
          )
        ],
      ),
      body: ListView(
        children: [
          // Search Box
          Container(
            margin: EdgeInsets.symmetric(vertical: 3,horizontal: 6),
            decoration: BoxDecoration(
              color:Colors.white,
              borderRadius: BorderRadius.circular(10)
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText:'Search',
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.filter_list),
                contentPadding: EdgeInsets.all(15)
              ),
            ),
          ),
          
          //Banner
          SizedBox(
            height: 150,
            child: PageView(
              onPageChanged: (value){
                setState(() { 
                  dotsIndex=value;
                });
              },
              children: [
                ItemBanner(image: 'assets/images/banner2.jpg'),
                ItemBanner(image: 'assets/images/banner1.webp'),
                ItemBanner(image: 'assets/images/banner3.avif')
              ]
            ),
          ),

          //sliding dots
          SizedBox(
            height: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [

                for (var c1=0;c1<3;c1++)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 250),
                    height: dotsIndex==c1?12:8,
                    width: dotsIndex==c1?12:8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: dotsIndex==c1? Colors.grey:Colors.grey.shade400
                    ),
                  ),
              ],
            ),
          ),

          //Categories
          ListTile(
            title: Text("Categories"),
            trailing: Text(
              "SHOW ALL",
              style: TextStyle(
                color: Colors.indigo
              ),
            ),
          ),

          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ItemCategories(icon: "buetyIcon.png", title: "Beuty",color: Colors.red,),
                ItemCategories(icon: "baby.png", title: "Baby",color: Colors.blue),
                ItemCategories(icon: "kitchen.png", title: "Kitchen",color: Colors.pink),
                ItemCategories(icon: "electronic.png", title: "Electronic",color: Colors.orange),
                ItemCategories(icon: "medicine.png", title: "Medicine",color: Colors.green),
              ],
            ),
          ),

          //Products
          ListTile(
            title: Text("Products"),
            trailing: Text(
              "SHOW ALL",
              style: TextStyle(
                color: Colors.indigo
              ),
            ),
          ),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 5),
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 1,
            mainAxisSpacing: 2,
            children: [
              ItemProduct(image: "product1.jpg", title: "Shoes that give you comfurt", price: "1000"),
              ItemProduct(image: "product2.jpg", title: "Best Phone under your pocket", price: "15000"),
              ItemProduct(image: "product3.jpg", title: "Model laptop for moden people", price: "80000"),
              ItemProduct(image: "product4.png", title: "Earphone which sound like you never feel", price: "500"),
              ItemProduct(image: "product5.jpg", title: "Confort bags which you carry everwhere", price: "800"),
              ItemProduct(image: "product6.webp", title: "This Summer no more problem", price: "1500"),
            ],
          )
        ],
      )
    );
  }
}