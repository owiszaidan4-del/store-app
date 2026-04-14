import 'package:storeapp/helper/api.dart';
import 'package:storeapp/models/AllPrudcts.dart';

class Getallproudct {
  Future<List<Allprudcts>> getAllPruduct() async {
    List<dynamic> data = await Api().get(
      url: "https://fakestoreapi.com/products",
    );
    List<Allprudcts> models = [];
    for (int i = 0; i < data.length; i++) {
      models.add(Allprudcts.Json(data[i]));
    }
    return models;
  }
}
