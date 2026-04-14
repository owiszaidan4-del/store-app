import 'package:flutter/material.dart';
import 'package:storeapp/models/AllPrudcts.dart';
import 'package:storeapp/serves/getAllProudct_servec.dart';
import 'package:storeapp/widgets/IconsWidget.dart';
import 'package:storeapp/widgets/itemContaenerWidget.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New Trend"),
        centerTitle: true,
        actions: [
          Iconswidget(icon_Action: () {}, icons: Icon(Icons.shopping_cart)),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.8,

            child: FutureBuilder<List<Allprudcts>>(
              future: Getallproudct().getAllPruduct(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Allprudcts> pruduct = snapshot.data!;
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemCount: pruduct.length,
                    padding: EdgeInsets.only(top: 70),
                    itemBuilder: (context, index) {
                      return Itemcontaenerwidget(
                        Img: pruduct[index].image,
                        title: pruduct[index].category,
                        price: " ${pruduct[index].price}",
                        Model: pruduct[index],
                        fav: () {},
                      );
                    },
                  );
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),

          Container(
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Iconswidget(icon_Action: () {}, icons: Icon(Icons.home)),
                Iconswidget(icon_Action: () {}, icons: Icon(Icons.search)),
                Iconswidget(
                  icon_Action: () {},
                  icons: Icon(Icons.shopping_cart),
                ),
                Iconswidget(icon_Action: () {}, icons: Icon(Icons.favorite)),
                Iconswidget(icon_Action: () {}, icons: Icon(Icons.person)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
