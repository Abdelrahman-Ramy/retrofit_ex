import 'package:flutter/material.dart';

class CustomTextFeild extends StatelessWidget {
  final String text;
  final TextEditingController textEditingController;
  const CustomTextFeild({
    required this.text,
    required this.textEditingController
    ,super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      decoration: InputDecoration(
        fillColor: Color(0xffEDEDED),
        filled: true,
        labelText: text,
        labelStyle: TextStyle(color: Color(0xffC2C2C2)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Color(0xff247CFF),
            style: BorderStyle.none,
          ),
        ),
      ),
    );
  }
}
