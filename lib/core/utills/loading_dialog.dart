import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showProcessingDialog({String? message}) {
  Get.dialog(
    PopScope(
      canPop: false,
      child: Dialog(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CupertinoActivityIndicator(),
              const SizedBox(height: 16),
              Text(message ?? 'Please wait...'),
            ],
          ),
        ),
      ),
    ),
    barrierDismissible: false,
  );
}

void hideProcessingDialog(){
  Get.back();
}
