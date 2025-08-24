import 'package:booklyapp/core/utlites/Styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomeTextbutton extends StatelessWidget{
final Color colorBackground;
final Color TextCololr;
final BorderRadius? borderradius;
final String text;
    CustomeTextbutton({required this.colorBackground, this.borderradius,required this.TextCololr,required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextButton(

        style: TextButton.styleFrom(
          backgroundColor: colorBackground,
          shape: RoundedRectangleBorder(
            borderRadius:borderradius ??BorderRadius.circular(16) ,
          ),
        ),
          onPressed: (){},

          child:Text(text,
            style: Styles.titleMedium.copyWith(
              color: TextCololr,
              fontWeight: FontWeight.w900,

            ),

          ),


      ),
    );
  }

}