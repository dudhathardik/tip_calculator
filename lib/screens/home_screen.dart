import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/intl.dart';
import 'package:tips_calc/database/boxes.dart';
import 'package:tips_calc/database/model/model.dart';
import 'package:tips_calc/screens/info.dart';
import 'package:tips_calc/screens/records.dart';
import 'package:tips_calc/services/admob_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../widgets/clipper.dart';

// ValueNotifier<bool> isPurchased = ValueNotifier(false);

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  BannerAd? banner;

  int? percentage = 0;
  int? incresedValue = 0;
  double? changedValue;
  String selectedValue = 'Up';

  double? countedValue;
  double? numberOfpeople;
  double? totalToServe;
  double? perPerson;
  num upPerPerson = 0;
  num downPerPerson = 0;
  num totUpServe = 0;
  num totDownServe = 0;
  late int numberOfPeople;
  late double amounT;

  TextEditingController numberController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController percentageController = TextEditingController();
  TextEditingController perAmtController = TextEditingController();
  TextEditingController finalAmtController = TextEditingController();
  TextEditingController perpersonAmtController = TextEditingController();

  // FocusNode numOfPeopleFocus = FocusNode();
  // FocusNode amountFocus = FocusNode();
  // FocusNode percentageFocus = FocusNode();
  // FocusNode perAmtFocus = FocusNode();

  int _currentIndex = 0;

  List<FocusNode> focusnodes = List<FocusNode>.generate(4, (index) => FocusNode());

  List<DataModel> recordsList = [];

  DataModel? _data;

  String numberFocus = '';
  String amtFocus = '';
  String prcntgFocus = '';
  String amtPerFocus = '';

  final f = new NumberFormat("##.##");
  String formatNum(num n) => f.format(n);

  List<String>? images = [
    'bg1.png',
    'bg2.png',
    'bg3.png',
    'bg4.png',
    'bg5.png',
    'bg6.png',
  ];

  @override
  void initState() {
    focusnodes[0].addListener(_onFocusChange1);
    focusnodes[1].addListener(_onFocusChange2);
    focusnodes[2].addListener(_onFocusChange3);
    focusnodes[3].addListener(_onFocusChange4);
    loadAd();
    Future.delayed(Duration(seconds: 2), () => {setState(() {})});
    print(Get.width);
    super.initState();
  }

  loadAd() async {
    setState(() {
      banner = AdMobService.myBannerAd();
    });
  }

  Future<void> share() async {
    await FlutterShare.share(
      title: 'Tip Calc',
      text:
          'Tip Calc\nNo of people:  ${numberController.text}\nPer Person:       \$${selectedValue == 'Up' ? upPerPerson : downPerPerson}\nTotal to server: \$${selectedValue == 'Up' ? totUpServe : totDownServe}',
      linkUrl: '',
      chooserTitle: '',
    );
  }

  _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw 'Could not launch $url';
    }
  }

  @override
  void dispose() {
    numberController.dispose();
    amountController.dispose();
    percentageController.dispose();
    perAmtController.dispose();
    finalAmtController.dispose();
    perpersonAmtController.dispose();
    banner?.dispose();
    focusnodes[0].removeListener(_onFocusChange1);
    focusnodes[1].removeListener(_onFocusChange2);
    focusnodes[2].removeListener(_onFocusChange3);
    focusnodes[3].removeListener(_onFocusChange4);
    focusnodes[0].dispose();
    focusnodes[1].dispose();
    focusnodes[2].dispose();
    focusnodes[3].dispose();
    super.dispose();
  }

  void _onFocusChange1() {
    setState(() {
      numberFocus = focusnodes[0].hasFocus.toString();
    });
  }

  void _onFocusChange2() {
    setState(() {
      amtFocus = focusnodes[1].hasFocus.toString();
    });
  }

  void _onFocusChange3() {
    setState(() {
      prcntgFocus = focusnodes[2].hasFocus.toString();
    });
  }

  void _onFocusChange4() {
    setState(() {
      amtPerFocus = focusnodes[3].hasFocus.toString();
    });
  }

  void updatedData() {
    numberController.text = _data!.numOfPeople.toString();
    amountController.text = _data!.amount.toString();
    changedValue = _data!.percentage.toDouble();
    percentageController.text = _data!.percentage.toString();
    perAmtController.text = _data!.perAmount.toDouble().toString();
    finalAmtController.text = _data!.totalAmount.toDouble().toStringAsFixed(2);
    perpersonAmtController.text = _data!.perPerson.toStringAsFixed(2);
    upPerPerson = _data!.upPerPerson.toInt();
    totUpServe = _data!.upTotalServe.toInt();
    downPerPerson = _data!.downPerPerson.toInt();
    totDownServe = _data!.downTotalServe.toInt();
    selectedValue = _data!.selected;
    setState(() {});
  }

  void updateCalc() {
    int numOfPeople = double.tryParse(numberController.text)?.toInt() ?? 1;
    double amount = double.tryParse(amountController.text) ?? 0;
    int per = double.tryParse(percentageController.text)?.toInt() ?? 0;

    changedValue = per.toDouble();

    if (numOfPeople != 0 && amount != 0) {
      num perAmt = (amount * changedValue!) / 100;
      num finalAmt = perAmt + amount;
      num perPerson = finalAmt / numOfPeople;

      perAmtController.text = perAmt.toStringAsFixed(2);
      finalAmtController.text = finalAmt.toStringAsFixed(2);
      perpersonAmtController.text = perPerson.toStringAsFixed(2);

      upPerPerson = ((double.tryParse(perpersonAmtController.text))!.ceil());

      downPerPerson = double.tryParse(perpersonAmtController.text)?.floor() ?? 0;

      totUpServe = upPerPerson * numOfPeople;
      totDownServe = downPerPerson * numOfPeople;

      numberOfPeople = numOfPeople;
      amounT = amount;

      setState(() {});
    }
    setState(() {});
  }

  void updateAmount() {
    num perAmt = num.parse(perAmtController.text);
    num finalAmt = perAmt + num.tryParse(amountController.text)!;
    num perPerson = finalAmt / num.tryParse(numberController.text)!.toInt();

    changedValue = (perAmt * 100) / num.tryParse(amountController.text)!;

    percentageController.text = changedValue!.toInt().toString();

    // perAmtController.text = perAmt.toString();
    finalAmtController.text = finalAmt.toStringAsFixed(2);
    perpersonAmtController.text = perPerson.toStringAsFixed(2);

    upPerPerson = ((double.tryParse(perpersonAmtController.text))!.ceil());

    downPerPerson = double.tryParse(perpersonAmtController.text)?.floor() ?? 0;

    totUpServe = upPerPerson * num.tryParse(numberController.text)!.toInt();
    totDownServe = downPerPerson * num.tryParse(numberController.text)!.toInt();

    numberOfPeople = num.tryParse(numberController.text)!.toInt();
    amounT = num.tryParse(amountController.text)!.toDouble();

    setState(() {});
  }

  void getRecordForEdit(int id) {
    print('...id is $id ....');
    final box = Boxes.getRecords();
    final data = box.values.where((element) => element.id == id);
    setState(() {
      _data = data.first;
      updatedData();
    });
  }

  void moveToRetrivepage() async {
    int? fetchedId = await Get.to(const RecordsScreen());
    if (fetchedId != null) {
      setState(() {
        getRecordForEdit(fetchedId);
      });
    }
  }

  Future? saveData(DataModel dataModel) {
    DateTime now = DateTime.now();
    final box = Boxes.getRecords();

    if (_data != null) {
      var index = box.values.toList().indexWhere((element) => element.id == _data!.id);
      box.deleteAt(index);
    }

    var values = dataModel;

    final data = DataModel()
      ..id = (box.length == 0 && box.isEmpty) ? 0 : box.values.last.id + 1
      ..numOfPeople = values.numOfPeople
      ..amount = values.amount
      ..percentage = values.percentage
      ..perAmount = values.perAmount
      ..totalAmount = values.totalAmount
      ..perPerson = values.perPerson
      ..upPerPerson = values.upPerPerson
      ..upTotalServe = values.upTotalServe
      ..downPerPerson = values.downPerPerson
      ..downTotalServe = values.downTotalServe
      ..selected = values.selected
      ..date = DateFormat('MM/dd/yyyy HH:mm a').format(now).toString();

    box.add(data);

    Get.dialog(
      AlertDialog(
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
            ),
            child: const Text(
              'Ok',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
        content: const Text(
          'Record Saved Successfully',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: KeyboardVisibilityBuilder(
        builder: (context, isKeyboardVisible) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              elevation: 2,
              title: const Text(
                'Tip Calculator',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w500,
                ),
              ),
              backgroundColor: Theme.of(context).primaryColor,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              actions: [
                InkWell(
                  onTap: () async {
                    await Get.to(const InfoPage());
                    banner = null;
                    banner = AdMobService.myBannerAd()
                      ..load().then((value) {
                        setState(() {});
                      });
                  },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: SvgPicture.asset(
                      'assets/images/info.svg',
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
              ],
            ),
            body: Stack(
              children: [
                SizedBox(
                  // width: MediaQuery.of(context).size.width,
                  // height: MediaQuery.of(context).size.height,
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: MediaQuery.of(context).size.height,
                      autoPlay: true,
                      autoPlayAnimationDuration: Duration(seconds: 6),
                      autoPlayInterval: Duration(seconds: 6),
                      scrollPhysics: NeverScrollableScrollPhysics(),
                      viewportFraction: 1.0,
                    ),
                    items: [
                      ...images!.map((e) {
                        return Container(
                          height: MediaQuery.of(context).size.height,
                          width: MediaQuery.of(context).size.width,
                          child: Image.asset(
                            'assets/images/$e',
                            fit: BoxFit.fill,
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
                Container(
                  width: Get.width,
                  height: Get.height,
                  // decoration: BoxDecoration(
                  //   image: DecorationImage(
                  //     image: AssetImage(
                  //       'assets/images/${images![backImage]}',
                  //     ),
                  //     fit: BoxFit.fill,
                  //   ),
                  // ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Container(
                                  width: Get.width,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black26,
                                        blurRadius: 5,
                                        spreadRadius: 1,
                                        blurStyle: BlurStyle.normal,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              'Number of People:',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            const Spacer(),
                                            Container(
                                              width: 90,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    blurRadius: 4,
                                                    color: Colors.black12,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                              ),
                                              padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 8),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: TextFormField(
                                                      controller: numberController,
                                                      focusNode: focusnodes[0],
                                                      onTap: () {
                                                        setState(() {
                                                          _currentIndex = 0;
                                                          FocusScope.of(context).requestFocus(focusnodes[0]);
                                                        });
                                                      },
                                                      onChanged: (value) {
                                                        if (value != '00') {
                                                          setState(() {
                                                            updateCalc();
                                                          });
                                                        }
                                                      },
                                                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp("^([0-9]{1,6})\$"))],
                                                      decoration: const InputDecoration(
                                                        isDense: true,
                                                        disabledBorder: InputBorder.none,
                                                        enabledBorder: InputBorder.none,
                                                        focusedBorder: InputBorder.none,
                                                        hintText: '00',
                                                        hintStyle: TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      textAlign: TextAlign.end,
                                                      keyboardType: TextInputType.number,
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                  if (numberFocus == 'true')
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          numberController.clear();
                                                          setState(() {
                                                            updateCalc();
                                                          });
                                                        },
                                                        child: Image.asset(
                                                          'assets/images/cancel.png',
                                                          width: 18,
                                                          height: 18,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 5),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              'Check Amount:',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Container(
                                              width: 90,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    blurRadius: 4,
                                                    color: Colors.black12,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                              ),
                                              padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 8),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: TextFormField(
                                                      autovalidateMode: AutovalidateMode.disabled,
                                                      controller: amountController,
                                                      focusNode: focusnodes[1],
                                                      onTap: () {
                                                        setState(() {
                                                          _currentIndex = 1;
                                                          FocusScope.of(context).requestFocus(focusnodes[1]);
                                                        });
                                                      },
                                                      onChanged: (value) {
                                                        if (value != '0.00') {
                                                          setState(() {
                                                            updateCalc();
                                                            amountController.selection = TextSelection.fromPosition(
                                                              TextPosition(offset: amountController.text.length),
                                                            );
                                                          });
                                                        }
                                                      },
                                                      inputFormatters: [
                                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                                          var finalText = newValue.text;
                                                          var numb = (num.tryParse(newValue.text.replaceAll(".", "")) ?? 0) / 100;
                                                          if (numb.isInfinite) {
                                                            return newValue.copyWith(text: "0.00");
                                                          }
                                                          finalText = numb.toStringAsFixed(2);
                                                          return newValue.copyWith(text: finalText);
                                                        })
                                                      ],
                                                      decoration: const InputDecoration(
                                                        isDense: true,
                                                        disabledBorder: InputBorder.none,
                                                        enabledBorder: InputBorder.none,
                                                        focusedBorder: InputBorder.none,
                                                        hintText: '0.00',
                                                        hintStyle: TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      textAlign: TextAlign.end,
                                                      keyboardType: TextInputType.number,
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                  if (amtFocus == 'true')
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          amountController.clear();
                                                          setState(() {
                                                            updateCalc();
                                                          });
                                                        },
                                                        child: Image.asset(
                                                          'assets/images/cancel.png',
                                                          width: 18,
                                                          height: 18,
                                                        ),
                                                      ),
                                                    )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 5, left: 5),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            SliderTheme(
                                              data: SliderThemeData(
                                                trackHeight: 5,
                                                overlayColor: Colors.transparent,
                                                disabledThumbColor: Colors.transparent,
                                                trackShape: CustomTrackShape(),
                                              ),
                                              child: Expanded(
                                                child: Stack(
                                                  children: [
                                                    const Positioned(
                                                      left: 10,
                                                      top: 33,
                                                      child: Text(
                                                        '0%',
                                                        style: TextStyle(color: Colors.grey),
                                                      ),
                                                    ),
                                                    const Positioned(
                                                      child: Text(
                                                        '100%',
                                                        style: TextStyle(color: Colors.grey),
                                                      ),
                                                      right: 5,
                                                      top: 33,
                                                    ),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                                      child: Slider(
                                                        value: changedValue ?? 0,
                                                        activeColor: Theme.of(context).primaryColor,
                                                        inactiveColor: const Color(0xFFF5F4F7),
                                                        divisions: 100,
                                                        min: 0,
                                                        max: 100,
                                                        onChanged: (value) {
                                                          setState(() {
                                                            changedValue = value;
                                                            percentageController.text = value.toInt().toString();
                                                            updateCalc();
                                                          });
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Container(
                                              width: 65,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    blurRadius: 4,
                                                    color: Colors.black12,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                              ),
                                              padding: EdgeInsets.only(left: 5, top: 1, bottom: 1, right: (prcntgFocus == 'true') ? 5 : 10),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: TextFormField(
                                                      controller: percentageController,
                                                      focusNode: focusnodes[2],
                                                      onTap: () {
                                                        setState(() {
                                                          _currentIndex = 2;
                                                          FocusScope.of(context).requestFocus(focusnodes[2]);
                                                        });
                                                      },
                                                      onChanged: (value) {
                                                        setState(() {
                                                          updateCalc();
                                                        });
                                                      },
                                                      decoration: const InputDecoration(
                                                        isDense: true,
                                                        disabledBorder: InputBorder.none,
                                                        enabledBorder: InputBorder.none,
                                                        focusedBorder: InputBorder.none,
                                                        hintText: '0',
                                                        hintStyle: TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      textAlign: TextAlign.end,
                                                      keyboardType: TextInputType.number,
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                  const Text(
                                                    '%',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                  if (prcntgFocus == 'true')
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          setState(() {
                                                            changedValue = 0;
                                                            percentageController.clear();
                                                            updateCalc();
                                                          });
                                                        },
                                                        child: Image.asset(
                                                          'assets/images/cancel.png',
                                                          width: 18,
                                                          height: 18,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Container(
                                              width: 90,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    blurRadius: 4,
                                                    color: Colors.black12,
                                                    offset: Offset(0, 0),
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: TextFormField(
                                                      focusNode: focusnodes[3],
                                                      onChanged: (value) {
                                                        setState(() {
                                                          updateAmount();
                                                          perAmtController.selection = TextSelection.fromPosition(
                                                            TextPosition(offset: perAmtController.text.length),
                                                          );
                                                        });
                                                      },
                                                      onTap: () {
                                                        setState(() {
                                                          _currentIndex = 3;
                                                          FocusScope.of(context).requestFocus(focusnodes[3]);
                                                        });
                                                      },
                                                      inputFormatters: [
                                                        TextInputFormatter.withFunction((oldValue, newValue) {
                                                          var finalText = newValue.text;
                                                          var numb = (num.tryParse(newValue.text.replaceAll(".", "")) ?? 0) / 100;
                                                          if (numb.isInfinite) {
                                                            return newValue.copyWith(text: "0.00");
                                                          }
                                                          finalText = numb.toStringAsFixed(2);
                                                          return newValue.copyWith(text: finalText);
                                                        })
                                                      ],
                                                      controller: perAmtController,
                                                      decoration: const InputDecoration(
                                                        isDense: true,
                                                        disabledBorder: InputBorder.none,
                                                        enabledBorder: InputBorder.none,
                                                        focusedBorder: InputBorder.none,
                                                        hintText: '0.00',
                                                        hintStyle: TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      textAlign: TextAlign.end,
                                                      keyboardType: TextInputType.number,
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                  if (amtPerFocus == 'true')
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 3),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          setState(() {
                                                            perAmtController.clear();
                                                            updateAmount();
                                                          });
                                                        },
                                                        child: Image.asset(
                                                          'assets/images/cancel.png',
                                                          width: 18,
                                                          height: 18,
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      customRows(
                                        'Total To Server:',
                                        totalToServe?.toStringAsFixed(2) ?? '0.00',
                                        finalAmtController,
                                      ),
                                      customRows(
                                        'Per Person:',
                                        perPerson?.toStringAsFixed(2) ?? '0.00',
                                        perpersonAmtController,
                                      ),
                                      const SizedBox(height: 4),
                                      roundValuesContainer(),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                bottomContainer(),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (isAdLoaded.value && banner != null)
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: SizedBox(
                            height: 50,
                            width: Get.width,
                            child: AdWidget(
                              ad: banner!,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (isKeyboardVisible) keyboardUpparPart(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget roundValuesContainer() {
    return ClipPath(
      clipper: Clipper(),
      child: Container(
        width: Get.width,
        padding: const EdgeInsets.only(top: 10, bottom: 5),
        decoration: const BoxDecoration(
          color: Color(0xFFFF8464),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 8, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  Expanded(
                    flex: 3,
                    child: Text(
                      'Round',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      'Down',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: Colors.white,
              thickness: 0.5,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 5, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Per Person',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Total To Server',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Select',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        children: [
                          Text(
                            upPerPerson.round().toStringAsFixed(2),
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            totUpServe.round().toStringAsFixed(2),
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: 21,
                            height: 21,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                unselectedWidgetColor: Colors.white,
                              ),
                              child: Transform.scale(
                                scale: 1.4,
                                child: Radio(
                                  value: 'Up',
                                  groupValue: selectedValue,
                                  onChanged: (val) {
                                    setState(() {
                                      selectedValue = val.toString();
                                    });
                                  },
                                  activeColor: Colors.white,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: const VisualDensity(
                                    horizontal: 0,
                                    vertical: 0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        children: [
                          Text(
                            downPerPerson.round().toStringAsFixed(2),
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            totDownServe.round().toStringAsFixed(2),
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: 21,
                            height: 21,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                unselectedWidgetColor: Colors.white,
                              ),
                              child: Transform.scale(
                                scale: 1.4,
                                child: Radio(
                                  value: 'Down',
                                  groupValue: selectedValue,
                                  onChanged: (val) {
                                    setState(() {
                                      selectedValue = val.toString();
                                    });
                                  },
                                  activeColor: Colors.white,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: const VisualDensity(
                                    horizontal: 0,
                                    vertical: 0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomContainer() {
    return Container(
      width: Get.width,
      // padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            spreadRadius: 1,
            blurStyle: BlurStyle.normal,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                numberController.clear();
                amountController.clear();
                percentageController.clear();
                changedValue = 0;
                perAmtController.clear();
                finalAmtController.clear();
                perpersonAmtController.clear();
                upPerPerson = 0;
                downPerPerson = 0;
                totDownServe = 0;
                totUpServe = 0;
                focusnodes[0].unfocus();
                focusnodes[1].unfocus();
                focusnodes[2].unfocus();
                focusnodes[3].unfocus();
                if (_data != null) {
                  _data = null;
                }
              });
            },
            child: Container(
              width: (Get.width / 5) - 10,
              // height:(Get.width / 5) - 14,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFfE64545),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/clear.svg',
                    height: 22,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Clear',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              if (amountController.text.isNotEmpty && percentageController.text.isNotEmpty) {
                _launchURL(
                    'mailto:?subject=Tip Calc&body=Tip Calc\nNo of people:  ${numberController.text}\nPer Person:       \$${selectedValue == 'Up' ? upPerPerson : downPerPerson}\nTotal to server: \$${selectedValue == 'Up' ? totUpServe : totDownServe}');
              } else {
                Get.dialog(
                  AlertDialog(
                    actionsAlignment: MainAxisAlignment.center,
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                        ),
                        child: const Text(
                          'Ok',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                    content: const Text(
                      'Please enter Check Amount and Percentage to send mail!',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                );
              }
            },
            child: Container(
              width: (Get.width / 5) - 10,
              // height: (Get.height * 0.08),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFf4DC1C1),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/email.svg',
                    height: 22,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'E-Mail',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              if (amountController.text.isNotEmpty && percentageController.text.isNotEmpty) {
                share();
              } else {
                Get.dialog(
                  AlertDialog(
                    actionsAlignment: MainAxisAlignment.center,
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                        ),
                        child: const Text(
                          'Ok',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                    content: const Text(
                      'Please enter Check Amount and Percentage to send message!',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                );
              }
            },
            child: Container(
              width: (Get.width / 5) - 10,
              // height: (Get.height * 0.08),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFf5086ED),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/text.svg',
                    height: 22,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Text',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              moveToRetrivepage();
            },
            child: Container(
              width: (Get.width / 5) - 10,
              // height: (Get.height * 0.08),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFfCB42A9),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/retrieve.svg',
                    height: 22,
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    child: const Text(
                      'Retrieve',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () async {
              if (amountController.text.isNotEmpty && percentageController.text.isNotEmpty) {
                final data = DataModel()
                  ..numOfPeople = numberOfPeople
                  ..amount = amounT
                  ..percentage = changedValue!.toInt()
                  ..perAmount = double.parse(perAmtController.text)
                  ..totalAmount = double.parse(finalAmtController.text)
                  ..perPerson = num.parse(perpersonAmtController.text)
                  ..upPerPerson = upPerPerson
                  ..upTotalServe = totUpServe.toDouble()
                  ..downPerPerson = downPerPerson
                  ..downTotalServe = totDownServe.toDouble()
                  ..selected = selectedValue;

                await saveData(data);
              } else {
                Get.dialog(
                  AlertDialog(
                    actionsAlignment: MainAxisAlignment.center,
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                        ),
                        child: const Text(
                          'Ok',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                    content: const Text(
                      'Please enter Check Amount and Percentage to save Record!',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                );
              }
            },
            child: Container(
              width: (Get.width / 5) - 10,
              // height: (Get.height * 0.08),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFf68BF96),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/save.svg',
                    height: 22,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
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

  Widget keyboardUpparPart() {
    return Positioned(
      bottom: MediaQuery.of(context).viewInsets.bottom,
      left: 0,
      right: 0,
      child: Container(
        width: Get.width,
        color: Colors.white,
        height: 60,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            TextButton(
              onPressed: () {
                if (_currentIndex != 0) {
                  setState(() {
                    _currentIndex--;
                    FocusScope.of(context).requestFocus(focusnodes[_currentIndex]);
                  });
                }
              },
              child: Text(
                'Previous',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: _currentIndex == 0 ? Colors.blue.withOpacity(0.5) : Colors.blue,
                ),
              ),
            ),
            SizedBox(width: 3),
            TextButton(
              onPressed: () {
                if (_currentIndex != 3) {
                  setState(() {
                    _currentIndex++;
                    FocusScope.of(context).requestFocus(focusnodes[_currentIndex]);
                  });
                }
              },
              child: Text(
                'Next',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: _currentIndex == 3 ? Colors.blue.withOpacity(0.5) : Colors.blue,
                ),
              ),
            ),
            Spacer(),
            TextButton(
              onPressed: () {
                setState(() {
                  FocusScope.of(context).unfocus();
                });
              },
              child: Text(
                'Done',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customRows(String title, String number, TextEditingController tec) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          Container(
            width: 90,
            decoration: BoxDecoration(
              // color: const Color(0xFFF5F4F7),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 4,
                  color: Colors.black12,
                  offset: Offset(0, 0),
                  spreadRadius: 1,
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            child: TextFormField(
              controller: tec,
              readOnly: true,
              decoration: InputDecoration(
                isDense: true,
                disabledBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: number,
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
              textAlign: TextAlign.end,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget customRows2(String title, String number1, String number2) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              number1,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                number2,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomTrackShape extends RoundedRectSliderTrackShape {
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double? trackHeight = sliderTheme.trackHeight;
    final double trackLeft = offset.dx;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
