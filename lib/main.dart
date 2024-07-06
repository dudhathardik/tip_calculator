  import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:tips_calc/database/model/model.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tips_calc/screens/home_screen.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

import 'screens/splash_screen.dart';

String androidBannerId = '';
String iOSBannerId = '';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Directory document = await getApplicationDocumentsDirectory();
  await Hive
    ..init(document.path)
    ..registerAdapter(DataModelAdapter());
  await Hive.openBox<DataModel>('dataRecords');

  MobileAds.instance.initialize();

  runApp(
    RestartWidget(
      child: const MyApp(),
    ),
  );
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFFFF8464),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    setupRemoteConfig();
    super.initState();
  }

  Future<FirebaseRemoteConfig> setupRemoteConfig() async {
    final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
    await remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 0),
      minimumFetchInterval: const Duration(seconds: 0),
    ));
    await remoteConfig.setDefaults(<String, dynamic>{
      'tipcalcandroid': '',
      'tipcalcios': '',
    });
    await remoteConfig.fetch();
    await remoteConfig.fetchAndActivate();
    try {
      var androidData = jsonDecode(remoteConfig.getString('tipcalcandroid'));
      var iOSData = jsonDecode(remoteConfig.getString('tipcalcios'));

      androidBannerId = androidData['admobbanner'];
      iOSBannerId = iOSData['admobbanner'];
    } catch (error) {
      log(error.toString());
    }

    return remoteConfig;
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tip Calculator',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF8464),
        fontFamily: 'Fredoka',
      ),
      home: SplashScreen(),
    );
  }
}

class RestartWidget extends StatefulWidget {
  RestartWidget({required this.child});

  final Widget child;

  static void restartApp(BuildContext context) {
    Get.offAll(HomePage());

    context.findAncestorStateOfType<_RestartWidgetState>()?.restartApp();
  }

  @override
  _RestartWidgetState createState() => _RestartWidgetState();
}

class _RestartWidgetState extends State<RestartWidget> {
  Key key = UniqueKey();

  void restartApp() {
    setState(() {
      key = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: key,
      child: widget.child,
    );
  }
}
