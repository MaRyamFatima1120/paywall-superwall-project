import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  String apiKey = Platform.isIOS
      ? "pk_JqmIJ_23aKwP2iX6d-EFl"
      : "pk_HAIIk2P-4iaFqZ_qzOVI-";
  await Superwall.configure(apiKey);



  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SuperWall & Paywall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'SuperWall & Paywall'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.blue,
        centerTitle: true,
        title: Text(widget.title,style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors. blue,
            foregroundColor: Colors.white,
            elevation: 2.0,
            maximumSize:Size(double.infinity, 40),
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),

            shape: BeveledRectangleBorder()

          ),
          onPressed: () async {
            try {
              await Superwall.shared.registerPlacement(
                'campaign_trigger',
                feature: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Feature unlocked!")),
                  );
                },
              );
              await Superwall.shared.dismiss();
            } catch (e) {
              print("⚠️ Error showing paywall: $e");
            }
          },

          child: const Text("Show Paywall"),
        ),
      ),
    );
  }
}
