import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/pages/root.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _pageController = PageController(initialPage: 0);
  int currentIndex = 0;

  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: 10.0,
      width: isActive ? 20 : 8,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: Constant.primarycolor,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  List<Widget> _buildindicator() {
    List<Widget> indicator = [];

    for (int i = 0; i < 3; i++) {
      if (currentIndex == i) {
        indicator.add(_indicator(true));
      } else {
        indicator.add(_indicator(false));
      }
    }
    return indicator;
  }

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
            controller: _pageController,
            onPageChanged: (int pages) {
              setState(() {
                currentIndex = pages;
              });
            },
            children: [
              CreatePage(
                image: 'assets/images/plant-one.png',
                title: Constant.titleOne,
                description: Constant.descriptionOne,
              ),
              CreatePage(
                image: 'assets/images/plant-two.png',
                title: Constant.titleTow,
                description: Constant.descriptionTow,
              ),
              CreatePage(
                image: 'assets/images/plant-three.png',
                title: Constant.titleThree,
                description: Constant.descriptionThree,
              ),
            ],
          ),
          Positioned(
            bottom: 80,
            left: 20,
            child: Row(children: _buildindicator()),
          ),
          Positioned(
            bottom: 65,
            right: 20,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Constant.primarycolor,
              ),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    if (currentIndex < 2) {
                      currentIndex++;
                      if (currentIndex < 3) {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return RootPage();
                          },
                        ),
                      );
                    }
                  });
                },
                icon: Icon(Icons.arrow_forward_ios, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CreatePage extends StatelessWidget {
  final String? image;
  final String? title;
  final String? description;
  const CreatePage({
    required this.image,
    required this.title,
    required this.description,

    super.key,
    // required This.image;
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 50, left: 50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 200, child: Image.asset(image!)),
          SizedBox(height: 20),
          Text(
            title!,
            style: TextStyle(
              color: Constant.primarycolor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Text(
            textAlign: TextAlign.center,
            description!,
            style: TextStyle(color: Constant.blackcolor, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
