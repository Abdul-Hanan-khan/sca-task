
import 'dart:math';
import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:word_up/core/error/exceptions.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:flutter/widgets.dart';
import 'dart:async';

import 'package:get/get.dart';

class Utilities {
 static String mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Invalid email format.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'invalid-credential':
        return 'The provided credentials are invalid';
      default:
        return e.message ?? AppStrings.somethingWrong;
    }
  }

 static String getMonthName(int month) {
   const months = [
     'January',
     'February',
     'March',
     'April',
     'May',
     'June',
     'July',
     'August',
     'September',
     'October',
     'November',
     'December',
   ];

   if (month < 1 || month > 12) {
     throw ArgumentError('Invalid month number: $month');
   }

   return months[month - 1];
 }
}

class LocalKeys{
  static String settingsKey='settings';
  static String lastPlayedDeck='last_played_deck';
}

class DeBouncer {
  final int milliseconds;
  VoidCallback? action;
  Timer? _timer;

  DeBouncer({required this.milliseconds});

  run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}

class Throttler {
  final int milliseconds;
  bool _ready = true;

  Throttler({required this.milliseconds});

  void run(VoidCallback action) {
    if (!_ready) return;
    _ready = false;
    action();
    Future.delayed(Duration(milliseconds: milliseconds), () {
      _ready = true;
    });
  }
}


class RandomPicker<T> {
  final List<T> _originalList;
  final List<int> _availableIndices = [];
  final Random _random = Random();

  RandomPicker(this._originalList) {
    _availableIndices.addAll(List.generate(_originalList.length, (i) => i));
  }

  T? pick() {
    if (_availableIndices.isEmpty) return null; // all picked
    int randomIndexInAvailable = _random.nextInt(_availableIndices.length);
    int originalIndex = _availableIndices[randomIndexInAvailable];
    _availableIndices.removeAt(randomIndexInAvailable); // remove so it won't be picked again
    return _originalList[originalIndex];
  }

  void reset() {
    _availableIndices.clear();
    _availableIndices.addAll(List.generate(_originalList.length, (i) => i));
  }
}


