import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';
import 'package:plant_app1/pages/detailpage.dart';

class NewFavList extends StatelessWidget {
  final int index;
  const NewFavList({
    super.key,
    required this.index,
    required List<Plant> plantlist,
  }) : _plantlist = plantlist;

  final List<Plant> _plantlist;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return Detailpage(plantId: _plantlist[index].plantId);
            },
          ),
        );
      },
      child: Container(
        height: 70,
        margin: EdgeInsets.only(bottom: 10, top: 10),
        padding: EdgeInsets.only(left: 10, top: 10),
        width: size.width,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 206, 203, 203),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            SizedBox(
              height: 20,
              child: Image.asset('assets/images/PriceUnit-green.png'),
            ),
            SizedBox(width: 5),
            Text(
              _plantlist[index].price.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Constant.primarycolor.withValues(green: 0.4),
                fontSize: 17,
              ),
            ),
            Spacer(),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Constant.primarycolor.withValues(green: 0.5),
                  ),
                ),
                Positioned(
                  bottom: 5,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 80,
                    child: Image.asset(_plantlist[index].imageURL),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  right: 80,

                  child: Column(
                    children: [
                      Text(
                        _plantlist[index].category,
                        style: TextStyle(fontWeight: FontWeight.w400),
                      ),
                      Text(
                        _plantlist[index].plantName,
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromARGB(255, 85, 85, 85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
