import 'dart:async';
import 'dart:io';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_share/flutter_share.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:launch_review/launch_review.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tips_calc/database/model/applink_model.dart';
import 'package:tips_calc/main.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:tips_calc/screens/home_screen.dart';
import 'package:tips_calc/screens/splash_screen.dart';
import 'package:tips_calc/services/admob_service.dart';
import 'package:tips_calc/widgets/more_apps.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({Key? key}) : super(key: key);

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  BannerAd? banner;
  // creates instance of inapp purchase flutter plugin
  // final InAppPurchase _inAppPurchase = InAppPurchase.instance;

  // prouct id of the app
  // final String _productID = 'tips_premium_plan';

  // bool _available = true;
  // List<ProductDetails> _products = [];
  // final List<PurchaseDetails> _purchases = [];
  // StreamSubscription<List<PurchaseDetails>>? _subscription;

  List<AppModel> playStroeApps = [
    AppModel(image: 'loan calc - lite.jpeg', link: '', title: 'Loan Calc - Lite'),
    AppModel(image: 'loan calc - pro.jpeg', link: '', title: 'Loan Calc - Pro'),
    AppModel(image: 'real estate agent.jpeg', link: '', title: 'Real Estate Agent App'),
    AppModel(image: 'loan officer.jpeg', link: '', title: 'Loan Officer App'),
    AppModel(image: 'lender.jpeg', link: '', title: 'Lender App'),
    AppModel(image: 'real estate broker.jpeg', link: '', title: 'Real Estate Broker App'),
    AppModel(image: 'rehab loan.jpeg', link: '', title: 'Rehab Loan App'),
    AppModel(image: 'short term loan.jpeg', link: '', title: 'Short Term Loan App'),
    AppModel(image: 'loan box.jpeg', link: '', title: 'LoanBox Coming soon'),
    AppModel(image: 'pill time.jpeg', link: '', title: 'Pill Time'),
  ];

  List<AppModel> appStroeApps = [
    AppModel(image: 'loan calc - lite.jpeg', link: 'https://play.google.com/store/apps/details?id=com.loancalc.lite', title: 'Loan Calc - Lite'),
    AppModel(image: 'loan calc - pro.jpeg', link: 'https://play.google.com/store/apps/details?id=com.loancalc.pro', title: 'Loan Calc - Pro'),
    AppModel(image: 'real estate agent.jpeg', link: '', title: 'Real Estate Agent App'),
    AppModel(image: 'loan officer.jpeg', link: '', title: 'Loan Officer App'),
    AppModel(image: 'lender.jpeg', link: '', title: 'Lender App'),
    AppModel(image: 'real estate broker.jpeg', link: '', title: 'Real Estate Broker App'),
    AppModel(image: 'rehab loan.jpeg', link: '', title: 'Rehab Loan App'),
    AppModel(image: 'short term loan.jpeg', link: '', title: 'Short Term Loan App'),
    AppModel(image: 'loan box.jpeg', link: '', title: 'LoanBox Coming soon'),
    AppModel(image: 'pill time.jpeg', link: '', title: 'Pill Time'),
  ];

  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
  );

  @override
  void initState() {
    // final Stream<List<PurchaseDetails>> purchaseUpdated = _inAppPurchase.purchaseStream;
    // if (isPurchased.value != true) {
    loadAd();
    // }
    // _subscription = purchaseUpdated.listen((purchaseDetailsList) {
    //   setState(() {
    //     _purchases.addAll(purchaseDetailsList);
    //     _listenToPurchaseUpdated(purchaseDetailsList);
    //   });
    // }, onDone: () {
    //   _subscription!.cancel();
    // }, onError: (error) {
    //   _subscription!.cancel();
    // });

    // _initialize();

    _initPackageInfo();

    super.initState();
  }

  loadAd() async {
    setState(() {
      banner = AdMobService.myBannerAd();
    });
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  // initialize method
  // void _initialize() async {
  //   _available = await _inAppPurchase.isAvailable();

  //   List<ProductDetails> products = await _getProducts(
  //     productIds: <String>{_productID},
  //   );

  //   setState(() {
  //     if (products.isEmpty) {
  //       _available = false;
  //     } else
  //       _products = products;
  //   });
  // }

  // void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
  //   purchaseDetailsList.forEach((PurchaseDetails purchaseDetails) async {
  //     SharedPreferences _prefs = await prefs;
  //     switch (purchaseDetails.status) {
  //       case PurchaseStatus.pending:
  //         //  _showPendingUI();

  //         break;
  //       case PurchaseStatus.purchased:
  //         _prefs.setBool('isPurchased', true);
  //         isPurchased.value = true;
  //         CoolAlert.show(
  //           context: context,
  //           type: CoolAlertType.success,
  //           text: "Payment Successed",
  //           onConfirmBtnTap: () {
  //             RestartWidget.restartApp(context);
  //           },
  //         );
  //         break;
  //       case PurchaseStatus.restored:
  //         // bool valid = await _verifyPurchase(purchaseDetails);
  //         // if (!valid) {
  //         //   _handleInvalidPurchase(purchaseDetails);
  //         // }
  //         break;
  //       case PurchaseStatus.error:
  //         print(purchaseDetails.error!);

  //         if (purchaseDetails.error!.message == "BillingResponse.itemAlreadyOwned") {
  //           isPurchased.value = true;
  //           _prefs.setBool('isPurchased', true);
  //           CoolAlert.show(
  //             context: context,
  //             type: CoolAlertType.info,
  //             text: "Oops! We just stepped on a rock. Already Owned",
  //             onConfirmBtnTap: () {
  //               RestartWidget.restartApp(context);
  //             },
  //           );
  //         } else {
  //           CoolAlert.show(
  //             context: context,
  //             type: CoolAlertType.error,
  //             text: "Oops! We just stepped on a rock. Please try again",
  //           );
  //         }

  //         // _handleError(purchaseDetails.error!);
  //         break;
  //       default:
  //         break;
  //     }

  //     if (purchaseDetails.pendingCompletePurchase) {
  //       await _inAppPurchase.completePurchase(purchaseDetails);
  //     }
  //   });
  // }

  // fetches the available products
  // Future<List<ProductDetails>> _getProducts({required Set<String> productIds}) async {
  //   ProductDetailsResponse response = await _inAppPurchase.queryProductDetails(productIds);

  //   return response.productDetails;
  // }

  // builds product widget
  // Widget _buildProduct({required ProductDetails product}) {
  //   return Container(
  //     width: Get.width,
  //     padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
  //     decoration: BoxDecoration(
  //       color: const Color.fromARGB(255, 255, 223, 213),
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         const Text(
  //           'Remove Ads',
  //           style: TextStyle(
  //             fontSize: 16,
  //             fontWeight: FontWeight.w500,
  //             color: Color.fromARGB(255, 0, 99, 3),
  //             letterSpacing: 1,
  //           ),
  //         ),
  //         ElevatedButton(
  //           onPressed: () {
  //             if (!isPurchased.value) _subscribe(product: product);
  //           },
  //           child: Text(
  //             isPurchased.value ? 'Purchased' : 'Buy',
  //             style: TextStyle(
  //               fontSize: 16,
  //               letterSpacing: 1,
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // buy the product
  // void _subscribe({required ProductDetails product}) {
  //   final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
  //   _inAppPurchase.buyNonConsumable(
  //     purchaseParam: purchaseParam,
  //   );
  // }

  @override
  void dispose() {
    // _subscription!.cancel();
    banner?.dispose();
    super.dispose();
  }

  // share option
  Future<void> share() async {
    await FlutterShare.share(
      title: 'Tip Calc',
      text: 'Tip Calc',
      linkUrl: Platform.isAndroid ? 'play.google.com/store/apps/details?id=com.qtc.tips_calc' : '',
      chooserTitle: '',
    );
  }

  _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  void _successDialog() {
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
          'Feedback sent Successfully!',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  // feedback box code
  void _feedbackDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: const Center(
                    child: Text(
                      'Feedback',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
                const Divider(
                  thickness: 0.5,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: customTextFormField('First Name'),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: customTextFormField('Last Name'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: customTextFormField('Email'),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: customTextFormField('Select Feedback'),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F4F7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.only(left: 8),
                    child: TextFormField(
                      minLines: 5,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        isDense: true,
                        disabledBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: 'Tell us what\'s on your mind',
                      ),
                      keyboardType: TextInputType.text,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          _successDialog();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.deepOrangeAccent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          child: const Text(
                            'Send Feedback',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        title: const Text(
          'Tip Calculator',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                width: Get.width,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      width: Get.width,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(0, 0),
                            color: Colors.black12,
                            blurRadius: 8,
                            spreadRadius: 2,
                            blurStyle: BlurStyle.outer,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () => LaunchReview.launch(
                              androidAppId: "com.qcm.tips_calc",
                              iOSAppId: "",
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/review.png',
                                  width: 45,
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Review',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: share,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/share.png',
                                  width: 45,
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Share',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: _feedbackDialog,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/feedback.png',
                                  width: 45,
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Feedback',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: Get.width,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(0, 0),
                            color: Colors.black12,
                            blurRadius: 8,
                            spreadRadius: 2,
                            blurStyle: BlurStyle.outer,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Version - ${_packageInfo.version}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Text(
                                'Jun-4-2022',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Version update details such as \ntoday date in us formate \nRevised UI/UX for better performance.',
                            softWrap: true,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: Get.width,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(0, 0),
                            color: Colors.black12,
                            blurRadius: 8,
                            spreadRadius: 2,
                            blurStyle: BlurStyle.outer,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                _launchURL('https://www.mortgagecalculatorforrealtors.com/terms-of-use/');
                              },
                              child: Text(
                                'Terms of Use',
                                style: TextStyle(
                                  fontSize: 14,
                                  letterSpacing: 1,
                                ),
                              ),
                              style: ButtonStyle(
                                padding: MaterialStateProperty.all(
                                  EdgeInsets.symmetric(vertical: 13),
                                ),
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                                backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                _launchURL('https://www.mortgagecalculatorforrealtors.com/privacy-policy/');
                              },
                              child: Text(
                                'Privacy Policy',
                                style: TextStyle(
                                  fontSize: 14,
                                  letterSpacing: 1,
                                ),
                              ),
                              style: ButtonStyle(
                                padding: MaterialStateProperty.all(
                                  EdgeInsets.symmetric(vertical: 13),
                                ),
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                                backgroundColor: MaterialStateProperty.all(Theme.of(context).primaryColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    // const Text(
                    //   'More Apps By Us',
                    //   style: TextStyle(
                    //     fontSize: 16,
                    //     fontWeight: FontWeight.w500,
                    //     letterSpacing: 2,
                    //     wordSpacing: 3,
                    //   ),
                    // ),
                    // const SizedBox(height: 10),
                    MoreApps(appList: playStroeApps, platform: 'iOS'),
                    const SizedBox(height: 15),
                    MoreApps(appList: appStroeApps, platform: 'Android'),

                    // _available
                    //     ? Column(
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           ListView.builder(
                    //             shrinkWrap: true,
                    //             physics: const NeverScrollableScrollPhysics(),
                    //             itemCount: _products.length,
                    //             itemBuilder: (context, index) {
                    //               return _buildProduct(
                    //                 product: _products[index],
                    //               );
                    //             },
                    //           ),
                    //         ],
                    //       )
                    //     : Container(
                    //         width: Get.width,
                    //         padding: const EdgeInsets.symmetric(vertical: 23, horizontal: 15),
                    //         decoration: BoxDecoration(
                    //           color: const Color.fromARGB(255, 255, 223, 213),
                    //           borderRadius: BorderRadius.circular(15),
                    //         ),
                    //         child: const Text(
                    //           'No Premium Plans Available!',
                    //           textAlign: TextAlign.center,
                    //           style: TextStyle(
                    //             fontSize: 16,
                    //           ),
                    //         ),
                    //       ),
                    // const SizedBox(height: 5),
                    // Container(
                    //   width: Get.width,
                    //   padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                    //   decoration: BoxDecoration(
                    //     color: const Color.fromARGB(255, 255, 223, 213),
                    //     borderRadius: BorderRadius.circular(8),
                    //   ),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       const Text(
                    //         'Privacy Policy',
                    //         style: TextStyle(
                    //           fontSize: 16,
                    //           fontWeight: FontWeight.w500,
                    //           color: Color.fromARGB(255, 0, 99, 3),
                    //           letterSpacing: 1,
                    //         ),
                    //       ),
                    //       ElevatedButton(
                    //         onPressed: () {
                    //           _launchURL('https://www.mortgagecalculatorforrealtors.com/privacy-policy/');
                    //         },
                    //         child: const Text(
                    //           'Click',
                    //           style: TextStyle(
                    //             fontSize: 16,
                    //             letterSpacing: 1,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(height: 5),
                    // Container(
                    //   width: Get.width,
                    //   padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                    //   decoration: BoxDecoration(
                    //     color: const Color.fromARGB(255, 255, 223, 213),
                    //     borderRadius: BorderRadius.circular(8),
                    //   ),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       const Text(
                    //         'Terms & Conditions',
                    //         style: TextStyle(
                    //           fontSize: 16,
                    //           fontWeight: FontWeight.w500,
                    //           color: Color.fromARGB(255, 0, 99, 3),
                    //           letterSpacing: 1,
                    //         ),
                    //       ),
                    //       ElevatedButton(
                    //         onPressed: () {
                    //           _launchURL('https://www.mortgagecalculatorforrealtors.com/terms-of-use/');
                    //         },
                    //         child: const Text(
                    //           'Click',
                    //           style: TextStyle(
                    //             fontSize: 16,
                    //             letterSpacing: 1,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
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
                child: AdWidget(
                  ad: banner!,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // general textformfield
  Widget customTextFormField(String hintText) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F4F7),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
      child: TextFormField(
        decoration: InputDecoration(
          isDense: true,
          disabledBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          hintText: hintText,
        ),
        keyboardType: TextInputType.text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
