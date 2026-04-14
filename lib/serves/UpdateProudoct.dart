import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:storeapp/helper/api.dart';
import 'package:storeapp/models/AllPrudcts.dart';
import 'package:storeapp/serves/getAllProudct_servec.dart';

class Updateproudoct {
  update({
    required String id,
    @required String? title,
    @required String? category,
    @required String? img,
    @required String? desc,
    @required String? price,
  }) async {
    var ee = await Getallproudct().getAllPruduct();
    var res = await Api().Update(
      url: "https://fakestoreapi.com/products/$id",
      body: {
        "title": title,
        "price": price,
        "description": desc,
        "image": img,
        "category": category,
      },
    );

    return Allprudcts.Json(res);
  }
}
