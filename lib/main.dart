import 'package:api_test/model/translated_words.dart';
import 'package:api_test/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

void main() {
  initHive();
  runApp(const MyApp());
}

late Box<TranslatedWords> wordBox;

Future<void> initHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TranslatedWordsAdapter());
  
  wordBox = await Hive.openBox<TranslatedWords>('words');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: HomeScreen(),
    debugShowCheckedModeBanner: false,
    
    );
  }
}
