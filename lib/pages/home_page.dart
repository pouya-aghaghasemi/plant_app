import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/models/models.dart';
import 'package:plant_app1/pages/detailpage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _RootPageState();
}

class _RootPageState extends State<HomePage> {
  int selectIndex = 0;
  bool toggelFavorit(bool fave) {
    return !fave;
  }

  final List<Plant> _plantlist = Plant.plantList;
  final List<String> _planttype = [
    '| پیشنهادی |',
    '| آپارتمانی |',
    '| محل کار |',
    '| گل باغچه ای|',
    '| گل سمی|',
  ];
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Container(
                  width: size.width * 0.9,

                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 218, 215, 215),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.mic),
                        Expanded(
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: TextField(
                              textAlign: TextAlign.start,
                              showCursor: true,
                              cursorColor: Constant.primarycolor,
                              decoration: InputDecoration(
                                hintText: ' جستجو ..   ',
                                hintStyle: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        Icon(Icons.search),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // list products
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              width: size.width,
              height: 70,
              child: ListView.builder(
                reverse: true,
                scrollDirection: Axis.horizontal,
                itemCount: _planttype.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: Text(
                        _planttype[index],
                        style: TextStyle(
                          fontWeight: selectIndex == index
                              ? FontWeight.bold
                              : FontWeight.w300,
                          color: selectIndex == index
                              ? Constant.primarycolor
                              : Constant.blackcolor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // product 1
            SizedBox(
              height: size.height * 0.3,
              child: ListView.builder(
                reverse: true,
                scrollDirection: Axis.horizontal,
                itemCount: _plantlist.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Detailpage(
                              plantId: _plantlist[index].plantId,
                            );
                          },
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Constant.primarycolor.withValues(green: 0.5),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 10,
                            right: 20,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              height: 40,
                              width: 40,
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    bool isfav = toggelFavorit(
                                      _plantlist[index].isFavorated,
                                    );
                                    _plantlist[index].isFavorated = isfav;
                                  });
                                },
                                icon: Icon(
                                  _plantlist[index].isFavorated == true
                                      ? Icons.favorite
                                      : Icons.favorite_border_outlined,
                                  size: 20,
                                ),
                                color: Constant.primarycolor,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 50,
                            bottom: 50,
                            right: 50,
                            left: 50,
                            child: Image.asset(_plantlist[index].imageURL),
                          ),
                          Positioned(
                            bottom: 15,
                            left: 20,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                r'$' + _plantlist[index].price.toString(),
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            right: 15,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _plantlist[index].category,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  _plantlist[index].plantName,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // text new product
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Text(
                ' گیاهان جدید ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            Container(
              height: size.height * 0.3,
              padding: EdgeInsets.symmetric(horizontal: 17),
              child: ListView.builder(
                itemCount: _plantlist.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Detailpage(
                              plantId: _plantlist[index].plantId,
                            );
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
                            child: Image.asset(
                              'assets/images/PriceUnit-green.png',
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            _plantlist[index].price.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Constant.primarycolor.withValues(
                                green: 0.4,
                              ),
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
                                  color: Constant.primarycolor.withValues(
                                    green: 0.5,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 5,
                                left: 0,
                                right: 0,
                                child: SizedBox(
                                  height: 80,
                                  child: Image.asset(
                                    _plantlist[index].imageURL,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                right: 80,

                                child: Column(
                                  children: [
                                    Text(
                                      _plantlist[index].category,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      _plantlist[index].plantName,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: const Color.fromARGB(
                                          255,
                                          85,
                                          85,
                                          85,
                                        ),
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
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
