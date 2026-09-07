import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';
import 'package:plant_app1/widgets/plant_widgets.dart';

class FavoritePage extends StatefulWidget {
  final List<Plant> favoritePlant;
  const FavoritePage({super.key, required this.favoritePlant});

  @override
  State<FavoritePage> createState() => _RootPageState();
}

class _RootPageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.favoritePlant.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/images/favorited.png'),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  ' |: ظاهرا شما به هیچ چیزی تا الان علاقه نداشته اید',
                  style: TextStyle(
                    color: Constant.primarycolor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            )
          : ListView.builder(
              itemCount: widget.favoritePlant.length,
              itemBuilder: (context, index) {
                Padding(padding: EdgeInsets.all(20));
                return NewFavList(
                  index: index,
                  plantlist: widget.favoritePlant,
                );
              },
            ),
    );
  }
}
