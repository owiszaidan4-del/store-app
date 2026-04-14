import 'dart:ffi';

import 'package:flutter/material.dart';

class Allprudcts {
  final int id;
  final String title;
  final dynamic price;
  final String description;
  final String image;
  final RatingClass ratingClass;
  final String category;

  Allprudcts({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.ratingClass,
    required this.category,
  });

  factory Allprudcts.Json(json) {
    return Allprudcts(
      id: json["id"],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      image: json['image'],
      ratingClass: json["rating"] != null
          ? RatingClass.fromjson(json['rating'])
          : RatingClass(rate: 0.0, count: 0),
      category: json["category"],
    );
  }
}

class RatingClass {
  var rate;
  final int count;

  RatingClass({required this.rate, required this.count});

  factory RatingClass.fromjson(json) {
    return RatingClass(rate: json['rate'], count: json['count']);
  }
}
