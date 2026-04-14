import 'package:storeapp/helper/api.dart';

class GetallcategoriesServes {
  getResponseGetallcategoriesServes() async {
    List<dynamic> Data = await Api().get(
      url: "https://fakestoreapi.com/products/categories",
    );
    return Data;
  }
}
