import 'package:flutter/material.dart';

typedef ontap = Function(String c);

// ignore: must_be_immutable
class TextFieldWidget extends StatelessWidget {
  TextFieldWidget({
    Key? key,
    required this.hint,
    required this.ontap,
    this.inputType,
  }) : super(key: key);
  String hint;
  TextInputType? inputType;
  Function(String) ontap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          TextField(
            keyboardType: inputType ?? TextInputType.text,
            onChanged: ontap,
            decoration: InputDecoration(
              hint: Text(
                hint,
                style: const TextStyle(color: Colors.black, fontSize: 12),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
