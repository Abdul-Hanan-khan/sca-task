import 'dart:io';
import 'package:vibration/vibration.dart';
import 'package:flutter/services.dart';

class VibrationService {
static  Future<void> vibrate() async {
    if (!await Vibration.hasVibrator()){
     print("No Vibration support");
    }
    if (Platform.isIOS) {
      HapticFeedback.mediumImpact();
    } else {
      Vibration.vibrate(duration: 300);
    }
  }
}