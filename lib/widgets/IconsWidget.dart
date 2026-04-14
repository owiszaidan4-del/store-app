import 'package:flutter/material.dart';

class Iconswidget extends StatelessWidget {
  Iconswidget({required this.icon_Action, required this.icons});
  Function() icon_Action;
  final Icon icons;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 8),
      child: IconButton(onPressed: icon_Action, icon: icons, iconSize: 33),
    );
  }
}
