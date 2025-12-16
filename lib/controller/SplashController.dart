import 'dart:developer';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class SplashController extends GetxController {
  var isVideoPlayed = false.obs;
  late VideoPlayerController videoController;
  var isFault = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeVideo();
  }

  void _initializeVideo() async {
    try {
      videoController = VideoPlayerController.asset('assets/videos/Loader.mp4');

      // Set up error handling before initialization
      videoController.addListener(() {
        if (videoController.value.hasError) {
          log('Video error: ${videoController.value.errorDescription}');
          isFault.value = true;
          update();
        }
      });

      try {
        await videoController.initialize();

        if (videoController.value.hasError) {
          log('Video error after initialization: ${videoController.value.errorDescription}');
          isFault.value = true;
          update();
          return;
        }

        log('Video initialized successfully. Duration: ${videoController.value.duration}');

        // Set volume to 0 in case there's no audio track
        await videoController.setVolume(0.0);
        await videoController.setLooping(false);

        // Add the listener after successful initialization
        videoController.addListener(_videoListener);

        // Start playing
        await videoController.play();
        update();

      } catch (e) {
        log('Error initializing video: $e');
        isFault.value = true;
        update();
      }
    } catch (e) {
      log('Error creating video controller: $e');
      isFault.value = true;
      update();
    }
  }

  void _videoListener() {
    if (videoController.value.hasError) {
      log('Playback error: ${videoController.value.errorDescription}');
      isFault.value = true;
      return;
    }

    if (videoController.value.position == videoController.value.duration) {
      isVideoPlayed.value = true;
    }
  }

  @override
  void onClose() {
    videoController.removeListener(_videoListener);
    videoController.dispose();
    super.onClose();
  }
}