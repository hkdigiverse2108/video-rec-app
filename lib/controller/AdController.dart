import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdController extends GetxController {
  static AdController get to => Get.find();

  final String appOpenAdUnitId = 'ca-app-pub-3940256099942544/9257395921';
  final String nativeAdUnitId = 'ca-app-pub-3940256099942544/2247696110';
  final String interstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';
  final String bannerAdUnitId = '	ca-app-pub-3940256099942544/9214589741';

  late AppOpenAd? appOpenAd;
  late NativeAd? nativeAd;
  late InterstitialAd? interstitialAd;
  late BannerAd? bannerAd;

  var isAppOpenAdLoaded = false.obs;
  var isNativeAdLoaded = false.obs;
  var isInterstitialAdLoaded = false.obs;
  var isBannerAdLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    initializeAds();
  }

  void initializeAds() {
    MobileAds.instance.initialize();
    loadAppOpenAd();
    // loadNativeAd();
    loadInterstitialAd();
    loadBannerAd();
  }

  void loadAppOpenAd() {
    AppOpenAd.load(
      adUnitId: appOpenAdUnitId,
      request: AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          appOpenAd = ad;
          isAppOpenAdLoaded.value = true;
        },
        onAdFailedToLoad: (error) {
          print('AppOpenAd failed to load: $error');
        },
      ),
    );
  }

  void showAppOpenAd() {
    if (isAppOpenAdLoaded.value && appOpenAd != null) {
      appOpenAd!.show();
      isAppOpenAdLoaded.value = false;
      loadAppOpenAd(); // Load a new ad after showing
    }
  }

  void loadNativeAd() {
    nativeAd = NativeAd(
      adUnitId: nativeAdUnitId,
      factoryId: 'listTile',
      request: AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          isNativeAdLoaded.value = true;
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('NativeAd failed to load: $error');
        },
      ),
    );
    nativeAd!.load();
  }

  Widget showNativeAd() {
    if (isNativeAdLoaded.value && nativeAd != null) {
      return Container(
        height: 100,
        child: AdWidget(ad: nativeAd!),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          interstitialAd = ad;
          isInterstitialAdLoaded.value = true;
        },
        onAdFailedToLoad: (error) {
          print('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (isInterstitialAdLoaded.value && interstitialAd != null) {
      interstitialAd!.show();
      isInterstitialAdLoaded.value = false;
      loadInterstitialAd(); // Load a new ad after showing
    }
  }

  void loadBannerAd() {
    bannerAd = BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          isBannerAdLoaded.value = true;
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('BannerAd failed to load: $error');
        },
      ),
    );
    bannerAd!.load();
  }

  Widget showBannerAd() {
    if (isBannerAdLoaded.value && bannerAd != null) {
      return Container(
        height: 50,
        child: AdWidget(ad: bannerAd!),
      );
    } else {
      return SizedBox.shrink();
    }
  }
}
