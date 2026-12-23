import 'package:introduction_screen/introduction_screen.dart';
import 'package:material_ui/material_ui.dart';

PageDecoration pageDecoration() {
  return PageDecoration(
    footerPadding: EdgeInsets.only(top: 35),
    pageColor: Colors.white,
    imageFlex: 6,
    bodyFlex: 3,
    imagePadding: EdgeInsets.only(top: 65),
    titlePadding: EdgeInsets.only(top: 45, bottom: 10),
    bodyPadding: EdgeInsets.symmetric(horizontal: 20),
    titleTextStyle: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    bodyTextStyle: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
  );
}

