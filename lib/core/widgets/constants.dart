import 'package:flutter/material.dart';


// ignore: must_be_immutable
class HeightBox extends StatelessWidget {
  double height;
  HeightBox({super.key,required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
    );
  }
}

// ignore: must_be_immutable
class WidthBox extends StatelessWidget {
  double width;
  WidthBox({super.key,required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width,);
  }
}


