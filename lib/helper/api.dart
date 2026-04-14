import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api {
  Future<List<dynamic>> get({required url}) async {
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List<dynamic> Data = jsonDecode(response.body);
      return Data;
    } else {
      throw Exception("owis pleas check on Status cod: ${response.statusCode}");
    }
  }

  post({
    required String url,

    @required dynamic body,
    @required String? auth,
  }) async {
    var response = await http.post(Uri.parse(url), body: body);
    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "this iis an error in status code ${response.statusCode}please checke${response.body}",
      );
    }
  }

  Update({required url, @required body}) async {
    var response = await http.put(Uri.parse(url), body: body);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "this iis an error in status code ${response.statusCode}please checke${response.body}",
      );
    }
  }
}
