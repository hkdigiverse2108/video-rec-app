import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_recovery/controller/HomeController.dart';
import 'package:video_recovery/views/compoenents/VideoPlayerWidget.dart';
import 'package:video_recovery/views/routes/AppRoutes.dart';
import 'package:video_recovery/views/utils/ImageUtils.dart';
import 'package:video_recovery/views/utils/ListUtils.dart';

class HomePage extends StatelessWidget {
  final HomeController _controller = Get.put(
    HomeController(),
  );

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: h * 0.16,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    ImageUtils.ImagePath + ImageUtils.DrawerVector,
                  ),
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            SizedBox(
              height: h * 0.04,
            ),
            ...DrawerList.map(
              (item) => ListTile(
                leading: Container(
                  height: h * 0.04,
                  width: h * 0.04,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        item['ImageURL'],
                      ),
                    ),
                  ),
                ),
                title: Text(
                  item['Name'],
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    fontSize: h * 0.02,
                  ),
                ),
                onTap: () => item['onTap'](context),
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  ImageUtils.ImagePath + ImageUtils.HomePageBG,
                ),
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(
              h * 0.02,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: h * 0.04,
                ),
                Row(
                  children: [
                    Builder(
                      builder: (BuildContext context) {
                        return GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          child: Container(
                            height: h * 0.05,
                            width: h * 0.05,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xffFFFFFF).withOpacity(0.2),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.menu,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      width: w * 0.04,
                    ),
                    Text(
                      "Hey there!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: h * 0.024,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: h * 0.02,
                ),
                Text(
                  "Lost important files? Tap 'Scan' to quickly recover photos, contacts, messages, and more. Restore your precious data with ease!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: h * 0.02,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                SizedBox(
                  height: h * 0.06,
                ),
                Expanded(
                  child: Container(
                    height: h * 0.56,
                    width: h * 0.3,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(ImageUtils.ImagePath + ImageUtils.HomePageVector),
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                    child: Center(
                      child: VideoPlayerWidget(height: h * 0.26,width: w * 0.5,),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    _controller.startScanning();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: h * 0.02,
                      right: h * 0.02,
                    ),
                    child: Container(
                      height: h * 0.064,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          h * 0.012,
                        ),
                        color: const Color(
                          0xfffe09400,
                        ),
                      ),
                      child: Center(
                        child: Obx(() {
                          return _controller.isScanning.value
                              ? const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          )
                              : Text(
                            "Start Scanning",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: h * 0.02,
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: h * 0.02,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
