import 'package:flutter/material.dart';

import 'pages/deletePage.dart';
import 'pages/getPage.dart';
import 'pages/homePage.dart';
import 'pages/patchPage.dart';
import 'pages/postPage.dart';
import 'pages/putPage.dart';
import 'pages/contactListPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => HomePage(),
        '/getpage': (context) => GetPage(),
        '/postpage': (context) => PostPage(),
        '/putpage': (context) => PutPage(),
        '/deletepage': (context) => DeletePage(),
        '/patchpage': (context) => PatchPage(),
        '/contactlistpage': (context) => ContactListPage(),
      },
      initialRoute: '/',
    );
  }
}
