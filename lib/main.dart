import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:snap_cheques/screens/HomePage.dart';
import 'package:snap_cheques/screens/ScanDocument.dart';
import 'package:snap_cheques/utils/style.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'Snap Cheques',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        visualDensity: VisualDensity.adaptivePlatformDensity,
        primaryColor: SnapChequeColors.snapChequePrimary,
        inputDecorationTheme: buildInputDecorationTheme(),
        colorScheme: ColorScheme.fromSwatch()
            .copyWith(secondary: SnapChequeColors.snapChequeSecondary),
        appBarTheme: buildAppBarTheme(),
        fontFamily: 'OpenSans',
      ),
      home: Scaffold(
        backgroundColor: Colors.transparent,
        body: ScanDocument()
        // HomePage(),
      ),
    );
  }
}

AppBarTheme buildAppBarTheme() {
  return const AppBarTheme(
    foregroundColor: Color(0xffffffff),
    backgroundColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    centerTitle: true,
    elevation: 0,
  );
}

InputDecorationTheme buildInputDecorationTheme() {
  return InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: SnapChequeColors.snapChequeSecondary,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: SnapChequeColors.snapChequeSecondary,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red),
    ),
  );
}

