import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _pageController = PageController(initialPage: 0);
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 10, right: 10),
            child: InkWell(
              onTap: () {},
              child: Text(
                'رد کردن ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          PageView(
            controller: PageController(),
            onPageChanged: (int pages) {
              setState(() {
                currentIndex = pages;
              });
            },
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 50, left: 50),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 200,

                      child: Image.asset('assets/images/plant-one.png'),
                    ),
                    SizedBox(height: 20),
                    Text(
                      Constant.titleOne,
                      style: TextStyle(
                        color: Constant.primarycolor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      textAlign: TextAlign.center,
                      Constant.descriptionOne,
                      style: TextStyle(
                        color: Constant.blackcolor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
