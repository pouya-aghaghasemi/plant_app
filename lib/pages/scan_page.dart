import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _RootPageState();
}

class _RootPageState extends State<ScanPage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
                  child: Icon(Icons.share, color: Constant.primarycolor),
                ),
              ],
            ),
          ),
          Positioned(
            top: 100,
            left: 30,
            right: 30,
            child: SizedBox(
              height: size.height * 0.8,
              width: size.width * 0.8,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: Image.asset('assets/images/code-scan.png'),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'برای اسکن گیاه کلیک کنید ',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Constant.primarycolor.withValues(green: 0.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
