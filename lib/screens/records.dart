import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tips_calc/database/boxes.dart';
import 'package:tips_calc/database/model/model.dart';
import 'package:tips_calc/screens/home_screen.dart';
import 'package:tips_calc/services/admob_service.dart';

class RecordsScreen extends StatefulWidget {
  const RecordsScreen({Key? key}) : super(key: key);

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  BannerAd? banner;
  @override
  void initState() {
    loadAd();
    super.initState();
  }

  @override
  void dispose() {
    banner?.dispose();
    super.dispose();
  }

  loadAd() async {
    setState(() {
      banner = AdMobService.myBannerAd();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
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
            child: ValueListenableBuilder<Box<DataModel>>(
              valueListenable: Boxes.getRecords().listenable(),
              builder: (context, box, _) {
                final recordList = box.values.toList().reversed.toList().cast<DataModel>();
                return Container(
                  width: Get.width,
                  height: Get.height,
                  padding: const EdgeInsets.all(10),
                  child: recordList.isEmpty
                      ? const Center(
                          child: Text(
                            'No records yet!',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.5,
                            ),
                          ),
                        )
                      : ListView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: recordList.length,
                          itemBuilder: (context, index) {
                            final dataList = recordList[index];
                            var atIndex = recordList.toList().reversed.toList().indexWhere((element) => element.id == recordList[index].id);
                            print(dataList.id);
                            return Dismissible(
                              key: UniqueKey(),
                              direction: DismissDirection.horizontal,
                              onDismissed: (direction) {
                                if ((direction == DismissDirection.endToStart) || (direction == DismissDirection.startToEnd)) {
                                  box.deleteAt(atIndex);
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3),
                                child: Card(
                                  elevation: 3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      print(recordList[index].id);
                                      Navigator.pop(context, recordList[index].id);
                                    },
                                    borderRadius: BorderRadius.circular(14),
                                    highlightColor: Colors.transparent,
                                    splashColor: Colors.green[100],
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Tip',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFFFF8464),
                                                ),
                                              ),
                                              const SizedBox(height: 12),
                                              Text(
                                                '${dataList.numOfPeople} People',
                                                style: const TextStyle(fontSize: 12),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Total : ',
                                                      style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        (dataList.selected == 'Up'
                                                            ? dataList.upTotalServe.toStringAsFixed(2)
                                                            : dataList.downTotalServe.toStringAsFixed(2)),
                                                        softWrap: false,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    Text(
                                                      dataList.date,
                                                      style: const TextStyle(
                                                        fontSize: 11,
                                                        color: Colors.black26,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 12),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(
                                                      '${dataList.percentage}%',
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 15),
                                                    Expanded(
                                                      child: Text(
                                                        'Per Person : \$' +
                                                            (dataList.selected == 'Up'
                                                                ? dataList.upPerPerson.toStringAsFixed(2)
                                                                : dataList.downPerPerson.toStringAsFixed(2)),
                                                        textAlign: TextAlign.end,
                                                        softWrap: false,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 15,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                );
              },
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
}
