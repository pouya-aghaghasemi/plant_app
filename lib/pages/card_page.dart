import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';
import 'package:plant_app1/widgets/plant_widgets.dart';

class CardPage extends StatefulWidget {
  final List<Plant> cardPlant;
  const CardPage({super.key, required this.cardPlant});

  @override
  State<CardPage> createState() => _RootPageState();
}

class _RootPageState extends State<CardPage> {
  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.cardPlant.fold<int>(
      0,
      (sum, plant) => sum + plant.price,
    );
    return Scaffold(
      body: widget.cardPlant.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/images/add-cart.png'),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  '. سبد خرید شما خالی است ',
                  style: TextStyle(
                    color: Constant.primarycolor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            )
          : Container(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.cardPlant.length,
                      itemBuilder: (context, index) {
                        Padding(padding: EdgeInsets.all(20));
                        return NewFavList(
                          index: index,
                          plantlist: widget.cardPlant,
                        );
                      },
                    ),
                  ),
                  Column(
                    children: [
                      Divider(thickness: 1),

                      Row(
                        children: [
                          SizedBox(
                            height: 20,
                            child: Image.asset(
                              'assets/images/PriceUnit-green.png',
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            totalPrice.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Constant.primarycolor,
                              fontSize: 17,
                            ),
                          ),
                          Spacer(),
                          Text(
                            'جمع کل',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
