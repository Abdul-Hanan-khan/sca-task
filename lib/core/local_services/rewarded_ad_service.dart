import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class RewardedAdService {
  RewardedAd? _rewardedAd;
  RxBool isLoadingAd = false.obs;
  void show({required VoidCallback onReward}) {
    if (_rewardedAd != null) {
      // Ad already loaded → show
      _rewardedAd!.show(onUserEarnedReward: (ad, reward) {
        onReward();
      });
      _rewardedAd = null;
      _load(); // preload next
    } else {
      isLoadingAd.value = true;
      // Ad not loaded → load and show after load
      RewardedAd.load(
        adUnitId: Platform.isAndroid
            ? 'ca-app-pub-3940256099942544/5224354917'
            : 'ca-app-pub-3940256099942544/1712485313',
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            isLoadingAd.value = false;
            _rewardedAd = ad;
            _rewardedAd!.show(onUserEarnedReward: (ad, reward) {
              onReward();
            });
            _rewardedAd = null;
            _load(); // preload next
          },
          onAdFailedToLoad: (error) {
            debugPrint('Rewarded ad failed to load: $error');
            isLoadingAd.value = false;
          },
        ),
      );
    }
  }

  void _load() {
    // Optional: preload next ad silently
    RewardedAd.load(
      adUnitId: Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/5224354917'
          : 'ca-app-pub-3940256099942544/1712485313',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
        },
      ),
    );
  }
}
