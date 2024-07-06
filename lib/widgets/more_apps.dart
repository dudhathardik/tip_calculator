// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:tips_calc/database/model/applink_model.dart';

class MoreApps extends StatefulWidget {
  String platform;
  List<AppModel> appList;
  MoreApps({
    Key? key,
    required this.platform,
    required this.appList,
  }) : super(key: key);

  @override
  State<MoreApps> createState() => _MoreAppsState();
}

class _MoreAppsState extends State<MoreApps> {
  _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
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
          Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 12),
            child: Text(
              'More Apps by us in ${widget.platform}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                wordSpacing: 2,
              ),
            ),
          ),
          Container(
            width: Get.width,
            child: Center(
              child: Wrap(
                direction: Axis.horizontal,
                alignment: WrapAlignment.start,
                runSpacing: 10,
                children: [
                  ...widget.appList.map(
                    (e) {
                      return InkWell(
                        onTap: () {
                          _launchURL(e.link.toString());
                        },
                        child: SizedBox(
                          width: (Get.width / 3) - 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                // width: 70,
                                height: 70,
                                clipBehavior: Clip.hardEdge,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  // color: Colors.green[100],
                                  image: DecorationImage(
                                    image: AssetImage(
                                      'assets/icons/${e.image.toString()}',
                                    ),
                                  ),
                                  // border: Border.all(
                                  //   color: Color.fromARGB(255, 0, 99, 3),
                                  //   style: BorderStyle.solid,
                                  //   width: 1.0,
                                  // ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              SizedBox(
                                width: 75,
                                child: Text(
                                  e.title.toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
