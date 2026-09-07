import 'package:flutter/material.dart';
import 'package:plant_app1/const/constant.dart';
import 'package:plant_app1/widgets/probody.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _RootPageState();
}

class _RootPageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.amber,
                border: Border.all(color: Constant.primarycolor, width: 3),
              ),
              width: 140,
              height: 140,

              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ساناز امینی',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
              ),
              SizedBox(width: 10),
              SizedBox(
                height: 20,

                child: Image.asset('assets/images/verified.png'),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Moallemi@gmail.com',
            style: TextStyle(color: const Color.fromARGB(255, 119, 119, 119)),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                BodyProfile(texti: 'پروفایل من ', iconi: Icons.person),
                SizedBox(height: 20),
                BodyProfile(texti: 'تنظیمات', iconi: Icons.settings),
                SizedBox(height: 20),
                BodyProfile(
                  texti: 'اطلاع رسانی ها',
                  iconi: Icons.notification_important,
                ),
                SizedBox(height: 20),
                BodyProfile(texti: 'شبکه های اجتماعی', iconi: Icons.share),
                SizedBox(height: 20),
                BodyProfile(texti: 'خروج', iconi: Icons.exit_to_app),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
