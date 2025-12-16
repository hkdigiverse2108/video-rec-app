import 'package:flutter/material.dart';
import 'package:video_recovery/views/routes/AppRoutes.dart';
import 'package:video_recovery/views/utils/GIFUtils.dart';
import 'package:video_recovery/views/utils/ImageUtils.dart';
import 'package:get/get.dart';
import 'package:video_recovery/controller/SplashController.dart';
import 'package:video_recovery/views/utils/permission.dart';
import 'package:video_player/video_player.dart';

import '../../controller/AdController.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final SplashController controller = Get.put(
      SplashController(),
    );
    Get.put(AdController());
    AdController.to.showInterstitialAd();
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  ImageUtils.ImagePath + ImageUtils.SplashImg,
                ),
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: h * 0.16),
              GestureDetector(
                onTap: () {
                  // Get.offAllNamed(AppRoutes.HOMESCREEN);
                },
                child: Container(
                  height: h * 0.24,
                  width: h * 0.3,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        GifUtils.GIFPath + GifUtils.SplashVector,
                      ),
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              SizedBox(height: h * 0.10),
              Center(
                child: Container(
                  height: h * 0.44,
                  width: w * 0.9,
                  padding: EdgeInsets.all(h * 0.02),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.5),
                    ),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(h * 0.01),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Recover Your",
                          style: TextStyle(
                            fontSize: h * 0.036,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "Lost Videos",
                          style: TextStyle(
                            fontSize: h * 0.036,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: h * 0.02),
                        Text(
                          "Recover lost or deleted Videos\nquickly and easily.",
                          style: TextStyle(
                            fontSize: h * 0.024,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: h * 0.04),
                        Obx(() {
                          if (controller.isVideoPlayed.value) {
                            return Center(
                              child: GestureDetector(
                                onTap: () async {
                                  final granted = await Permissions
                                      .cameraFilesAndLocationPermissionsGranted();
                                  if (granted) {
                                    Get.offAllNamed(AppRoutes.HOMESCREEN);
                                  } else {
                                    Get.snackbar(
                                      'Permissions Required',
                                      'Please grant the necessary permissions to proceed.',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  }
                                },
                                child: Container(
                                  height: h * 0.06,
                                  width: w * 0.8,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.circular(h * 0.012),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          'assets/images/GetStarted.png'),
                                      fit: BoxFit.fitHeight,
                                    ),
                                  ),
                                  child: const Center(
                                    child: SizedBox.expand(),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return Center(
                              child: SizedBox(
                                height: h * 0.06,
                                width: w * 0.8,
                                child: controller.isFault.value
                                    ? GestureDetector(
                                        onTap: () async {
                                          final granted = await Permissions
                                              .cameraFilesAndLocationPermissionsGranted();
                                          if (granted) {
                                            Get.offAllNamed(
                                                AppRoutes.HOMESCREEN);
                                          } else {
                                            Get.snackbar(
                                              'Permission'
                                                  's Required',
                                              'Please grant the necessary permissions to proceed.',
                                              snackPosition:
                                                  SnackPosition.BOTTOM,
                                            );
                                          }
                                        },
                                        child: Container(
                                          height: h * 0.06,
                                          width: w * 0.8,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                                h * 0.012),
                                            image: const DecorationImage(
                                              image: AssetImage(
                                                  'assets/images/GetStarted.png'),
                                              fit: BoxFit.fitHeight,
                                            ),
                                          ),
                                          child: const Center(
                                            child: SizedBox.expand(),
                                          ),
                                        ),
                                      )
                                    : Image.asset("assets/gif/Loader.gif"),
                              ),
                            );
                          }
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
