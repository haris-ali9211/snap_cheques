import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:snap_cheques/screens/HomePage.dart';
import 'package:snap_cheques/screens/ScanDocument.dart';
import 'package:snap_cheques/screens/TextExtractor.dart';
import 'package:snap_cheques/utils/style.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      home: const MainPage(), // Moving the scaffold here
    );
  }
}

class MainPage extends StatelessWidget { // New widget to hold Scaffold
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snap Cheques'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Wrap ElevatedButton in SizedBox to give it a fixed width
            SizedBox(
              width: 200, // Set a common width for the button
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HomePage()),
                  );
                },
                child: const Text('Test Light Sensor'),
              ),
            ),
            SizedBox(width: 20), // Space between the buttons
            SizedBox(
              width: 200, // Set the same width for the second button
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ScanDocument()),
                  );
                },
                child: const Text('Test ML Kit'),
              ),
            ),
            SizedBox(width: 20), // Space between the buttons
            SizedBox(
              width: 200, // Set the same width for the second button
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TextExtractor()),
                  );
                },
                child: const Text('Test OCR'),
              ),
            ),
          ],
        ),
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
