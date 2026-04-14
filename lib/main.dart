import 'package:flutter/material.dart';
import 'package:storeapp/views/HomePage.dart';
import 'package:storeapp/views/UpdateProduct.dart';

void main() {
  runApp(AppStore());
}

class AppStore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MaterialPageRoute(builder:);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      routes: {"UpdateProduct": (context) => UpdateProduct()},
    );
  }
}
