import 'dart:convert';

import 'package:flutter/cupertino.dart';

import 'package:http/http.dart' as http;
import 'package:storeapp/helper/api.dart';

class Addnewproduct {
  Addnewpruduct({
    required String url,
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
    @required String? auth,
  }) async {
    var response = await Api().post(
      url: url,
      body: {
        ' title': title,
        'price': price,
        'description': description,
        'image': image,
        'category': category,
      },
      auth: auth,
    );

    print(response);
  }
}
