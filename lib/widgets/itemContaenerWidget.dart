import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:storeapp/models/AllPrudcts.dart';

class Itemcontaenerwidget extends StatelessWidget {
  Itemcontaenerwidget({
    super.key,
    required this.Img,
    required this.title,
    required this.price,
    required this.fav,
    required this.Model,
  });
  String Img;
  String title;
  String price;
  Allprudcts Model;
  Function() fav;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, "UpdateProduct", arguments: [Model]),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 170,
              height: 120,

              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    spreadRadius: 5,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            title,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),

                          Text("\$$price", style: TextStyle(fontSize: 10)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10, bottom: 10),
                      child: Icon(Icons.favorite),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              top: -80,
              left: 30,
              child: Image(
                image: NetworkImage(Img),
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width * 0.3,
                height: 100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
