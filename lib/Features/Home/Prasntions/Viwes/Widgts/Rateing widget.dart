import 'package:booklyapp/core/utlites/Styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class rateingbooks extends StatelessWidget{
 final  double rateing;
 final int  coumt;
 rateingbooks({  required this.rateing,required this.coumt});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
     Icon(FontAwesomeIcons.solidStar,
        size: 20,
       color: Color(0xffFFDD4F),

     ),
        SizedBox(
          width: 6.3,
        ),
        Text("($rateing)",
        style: Styles.textStyle16.copyWith(
          fontWeight: FontWeight.w700,
        ),
        ),
        SizedBox(
          width: 5,
        ),

        Text("$coumt",
        style: Styles.textStyle14.copyWith(
          color: Color(0xff707070),
          fontWeight: FontWeight.w700,

        ),

        ),


      ],
    );
    throw UnimplementedError();
  }

}