import 'package:flutter/material.dart';

class SnapChequeStyles {
  static var _fontFamily = 'Poppins';

  static TextStyle heading1() {
    return TextStyle(fontFamily: _fontFamily, fontSize: 24, height: 3.0);
  }

  static TextStyle body2() {
    return TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.bold,
        color: SnapChequeColors.snapChequePrimaryText);
  }

  static TextStyle body3() {
    return TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        height: 1.8,
        fontWeight: FontWeight.normal,
        color: SnapChequeColors.snapChequePrimaryText);
  }

  static TextStyle body14() {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      height: 2.1,
    );
  }

  static TextStyle body5() {
    return TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        height: 1.8,
        fontWeight: FontWeight.bold,
        color: SnapChequeColors.snapChequePrimaryText);
  }

  static TextStyle setStyle({required TextStyle style, required Color color}) {
    return style.copyWith(color: color);
  }
}

class SnapChequeColors {
  static var snapChequePrimaryText = Color(0xFF000000);
  static var snapChequeSecondaryText = Color(0xFFFFFFFF);
  static var black = Color(0xFF000000);
  static var white = Color(0xFFFFFFFF);
  static var darkBlue = Color(0xFF30067F);
  static var snapChequePrimary = Color(0xFFFFFFFF);
  static var snapChequeSecondary = Color(0xFF4A48FE);
  static var snapChequeDarkSecondary = Color(0xFF4848FE);
  static var snapChequeSecondaryLight = Color(0xFFCDCCFF);
  static var snapChequeSecondaryLight2 = Color(0xFFEDEDFF);
  static var snapChequeSecondarySoftLight = Color(0xFFFAFAFF);
  static var snapChequeInputBackground = Color(0xfff3f0ee);
  static var snapChequeInputBackgroundShade200 = Color(0xff787775);
  static var snapChequeInputBackgroundSoftShade = Color(0x737374);
  static var snapChequeInputBackgroundForLinearGradient1 = Color(0xFFF6E87B);
  static var snapChequeInputBackgroundForLinearGradient2 = Color(0xFFFFF9F7);

  static var snapChequePurple1 = Color(0xFF440098);
  static var snapChequePurple2 = Color(0xFF4a2d8c);
  static var snapChequePurple3 = Color(0xFF1a0b63);

  static var snapChequeOrange1 = Color(0xFFFFC228);
  static var snapChequeOrange2 = Color(0xFFFFC22a);
  static var snapChequeOrange3 = Color(0xFFe79a00);

  static var snapChequeBrown1 = Color(0xFFa43d2f);
  static var snapChequePink = Color(0xFFFFEBED);
  static var snapChequeCaffeine = Color(0xFFEEE1DD);
  static var snapChequeProgressCaffeine = Color(0xFF321C1C);
  static var snapChequeProgressGreen = Color(0xFFD8F3ED);
  static var snapChequeCheckGreen = Color(0xFF8FC985);

  static var snapChequePostionGrey = Color(0xFFC4C4C4);
  static var snapChequePostionDarkGrey = Color(0xFF8A8A8A);
  static var snapChequePostionEllipse = Color(0xFFA47F51);
  static var snapChequeGreen = Color(0xFF49a29d);
  static var snapChequeGrey = Color(0xFFD9D9D9);
  static var snapChequeLightGreen = Color(0xFF35C658);
  static var snapChequeYellow = Color(0xFFFFDD94);
  static var snapChequeOrange = Color(0xFFF58200);
  static var snapChequeBlue = Color(0xFF8FD0FF);
  static var snapChequeGreenTea = Color(0xFF8DB360);
  static var snapChequeCoffee = Color(0xFFAB521C);
  static var snapChequeJuice = Color(0xFFEB9600);
  static var snapChequeSmoothie = Color(0xFFFF6170);
  static var snapChequeSoda = Color(0xFFCA7888);
  static var snapChequeMilk = Color(0xFFAEB0B7);
  static var snapChequeProgressBar = Color(0xFF1098F7);
  static var snapChequeLightBlue = Color(0xFFECF2FE);
  static var snapChequeLightLightBlue = Color(0xFFCFDFFC);
  static var snapChequeLIGHTPURPLE = Color(0xFFE1E1FF);
  static var snapChequeInputTextBackground = Color(0xfff3f0ee);
}
