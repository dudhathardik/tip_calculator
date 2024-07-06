import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tips_calc/database/model/model.dart';
import 'package:tips_calc/screens/home_screen.dart';
import 'package:tips_calc/services/admob_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

Future<SharedPreferences> prefs = SharedPreferences.getInstance();

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 1), () async {
      _openBox();
      // SharedPreferences _prefs = await prefs;
      // if (_prefs.containsKey('isPurchased')) {
      //   isPurchased.value = true;
      // } else {
      //   isPurchased.value = false;
      // }
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HomePage(),
          ));
      // Get.off(HomePage());
    });
    super.initState();
  }

  Future _openBox() async {
    if (Hive.isBoxOpen('dataRecords')) {
    } else {
      var dir = await getApplicationDocumentsDirectory();
      Hive.init(dir.path);
      await Hive.openBox<DataModel>('dataRecords');
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/applogo.png',
                width: Get.width / 2.7,
              ),
              const SizedBox(height: 10),
              const Text(
                'Tip Calculator',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
