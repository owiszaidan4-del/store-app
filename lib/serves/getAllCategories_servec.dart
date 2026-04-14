import 'package:storeapp/helper/api.dart';
import 'package:storeapp/models/AllPrudcts.dart';

class GetallcategoriesServec {
  Future<List<Allprudcts>> getcategoriesType({required category_name}) async {
    List<dynamic> Data = await Api().get(
      url: 'https://fakestoreapi.com/products/category/$category_name',
    );
    List<Allprudcts> ModelTypeCatogre = [];
    for (int i = 0; i < Data.length; i++) {
      ModelTypeCatogre.add(Allprudcts.Json(Data[i]));
    }
    return ModelTypeCatogre;
  }
}
