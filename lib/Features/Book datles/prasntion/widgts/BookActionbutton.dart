import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/widgts/Custome Txet Button.dart';

class BookActionbutton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Row(
        children: [
          Expanded(
            child: CustomeTextbutton(
              text: "80.00 LE",
              colorBackground: Colors.white,
              TextCololr: Colors.black,
              borderradius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: CustomeTextbutton(
              text: "Free Preview",
              colorBackground: Color(0xffEf8262),
              TextCololr: Colors.white,
              borderradius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
    throw UnimplementedError();
  }
}
