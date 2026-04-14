import 'package:flutter/material.dart';
import 'package:storeapp/models/AllPrudcts.dart';
import 'package:storeapp/serves/UpdateProudoct.dart';
import 'package:storeapp/widgets/coustomTextFiled.dart';

class UpdateProduct extends StatelessWidget {
  String? productN;
  String? desc;
  dynamic price;
  String? image;
  @override
  Widget build(BuildContext context) {
    var Model = ModalRoute.settingsOf(context)!.arguments as List<Allprudcts>;
    var prModel = Model[0];
    return Scaffold(
      appBar: AppBar(title: Text("Update product"), centerTitle: true),
      body: Column(
        children: [
          TextFieldWidget(
            hint: "product Name",
            ontap: (p0) {
              productN = p0;
            },
          ),
          TextFieldWidget(
            hint: "descreption",
            ontap: (p0) {
              desc = p0;
            },
          ),
          TextFieldWidget(
            hint: "Price",
            ontap: (p0) {
              price = double.parse(p0);
            },
            inputType: TextInputType.number,
          ),
          TextFieldWidget(
            hint: "Image",
            ontap: (p0) {
              image = p0;
            },
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await dataWellUpdate(prModel);
              } catch (e) {
                print(e);
              }
            },
            child: Text("Update"),
            style: ElevatedButton.styleFrom(),
          ),
        ],
      ),
    );
  }

  Future<void> dataWellUpdate(Allprudcts prModel) async {
    var oo = await Updateproudoct().update(
      id: "${prModel.id}",
      desc: desc != null ? desc : prModel.description,
      img: image ?? prModel.image,
      price: "$price" ?? prModel.price,
      title: productN ?? prModel.title,
      category: prModel.category,
    );
  }
}
