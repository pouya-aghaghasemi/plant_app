import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';
import 'package:plant_app1/pages/card_page.dart';
import 'package:plant_app1/pages/favorite_page.dart';
import 'package:plant_app1/pages/home_page.dart';
import 'package:plant_app1/pages/profile_page.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:plant_app1/pages/scan_page.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int bottomindex = 0;
  List<Plant> favorites = [];
  List<Plant> mycard = [];
  List<Widget> page() {
    return [
      HomePage(),
      FavoritePage(favoritePlant: favorites),
      CardPage(cardPlant: mycard),
      ProfilePage(),
    ];
  }

  List<IconData> icons = [
    Icons.home,
    Icons.favorite,
    Icons.shopping_cart,
    Icons.person,
  ];

  List<String> appBarTitle = ['خانه', 'علاقه‌مندی ها', 'سبد خرید', 'پروفایل'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.notifications,
                color: const Color.fromARGB(255, 109, 109, 109),
              ),
              Text(
                appBarTitle[bottomindex],
                style: TextStyle(
                  color: const Color.fromARGB(255, 109, 109, 109),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: IndexedStack(index: bottomindex, children: page()),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScanPage()),
            );
          });
        },
        backgroundColor: Constant.primarycolor.withValues(green: 0.5),
        child: Image.asset('assets/images/code-scan-two.png', height: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: icons,
        activeIndex: bottomindex,
        onTap: (value) {
          setState(() {
            bottomindex = value;
            final List<Plant> favoritePlant = Plant.getFavoritedPlants();
            final List<Plant> cardPlant = Plant.addedToCartPlants();

            favorites = favoritePlant.toSet().toList();
            mycard = cardPlant.toSet().toList();
          });
        },
        activeColor: Constant.primarycolor,
        gapLocation: GapLocation.center,
      ),
    );
  }
}
