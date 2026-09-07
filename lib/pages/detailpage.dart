import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';

class Detailpage extends StatefulWidget {
  final int plantId;
  const Detailpage({super.key, required this.plantId});

  @override
  State<Detailpage> createState() => _DetailpageState();
}

class _DetailpageState extends State<Detailpage> {
  bool toggelCard(bool isSelect) {
    return !isSelect;
  }

  bool accept = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    List<Plant> plantlist = Plant.plantList;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 20,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 197, 195, 195),
                    ),
                    child: Icon(Icons.close, color: Constant.primarycolor),
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color.fromARGB(255, 197, 195, 195),
                  ),
                  child: plantlist[widget.plantId].isFavorated == true
                      ? Icon(Icons.favorite, color: Constant.primarycolor)
                      : Icon(
                          Icons.favorite_outline_sharp,

                          color: Constant.primarycolor,
                        ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 100,
            left: 10,

            child: SizedBox(
              width: size.width * 0.9,
              height: size.width * 0.9,
              child: Stack(
                children: [
                  Positioned(
                    top: 30,

                    child: SizedBox(
                      height: 270,

                      child: Image.asset(plantlist[widget.plantId].imageURL),
                    ),
                  ),
                  Positioned(
                    right: 0.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Plantiwidg(
                          title: 'اندازه گیاه',
                          feture: plantlist[widget.plantId].size,
                        ),
                        SizedBox(height: 14),
                        Plantiwidg(
                          title: 'رطوبت هوا',
                          feture: plantlist[widget.plantId].humidity.toString(),
                        ),
                        SizedBox(height: 14),
                        Plantiwidg(
                          title: 'دمای نگهداری',
                          feture: plantlist[widget.plantId].temperature,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0.0,
            right: 0.0,
            left: 0.0,

            child: Container(
              height: size.height * 0.5,
              width: size.width,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Constant.primarycolor.withValues(alpha: 128),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(padding: EdgeInsets.only(top: 40)),
                  Text(
                    plantlist[widget.plantId].plantName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Constant.primarycolor.withValues(green: 0.4),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star, color: Constant.primarycolor),
                      Text(
                        plantlist[widget.plantId].rating.toString(),
                        style: TextStyle(
                          color: Constant.primarycolor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      SizedBox(
                        height: 30,
                        width: 30,
                        child: Image.asset('assets/images/PriceUnit-green.png'),
                      ),
                      SizedBox(width: 10),
                      Text(
                        plantlist[widget.plantId].price.toString(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    plantlist[widget.plantId].decription,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromARGB(255, 61, 61, 61),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Container(
              padding: EdgeInsets.only(),
              height: 55,
              width: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Constant.primarycolor.withValues(alpha: 128),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: accept
                    ? Container(
                        key: const ValueKey('check'),
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          size: 18,
                          color: Constant.primarycolor,
                        ),
                      )
                    : const Icon(
                        Icons.shopping_cart,
                        key: ValueKey('cart'),
                        color: Colors.white,
                      ),
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: InkResponse(
              onTap: () {
                setState(() {
                  bool isSelect = toggelCard(
                    plantlist[widget.plantId].isSelected,
                  );
                  plantlist[widget.plantId].isSelected = isSelect;
                  accept = true;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.blueAccent,
                      content: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),

                          SizedBox(width: 8),
                          Text('محصول به سبد خرید اضافه شد'),
                        ],
                      ),
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                });
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Constant.primarycolor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'افزودن به سبد خرید',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Plantiwidg extends StatelessWidget {
  final String? title;
  final String? feture;
  const Plantiwidg({this.title, this.feture, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(title!, style: TextStyle(fontSize: 18)),
        Text(
          feture!,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Constant.primarycolor,
          ),
        ),
      ],
    );
  }
}
