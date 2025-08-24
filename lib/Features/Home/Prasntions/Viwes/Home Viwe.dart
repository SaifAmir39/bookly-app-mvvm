import 'package:booklyapp/Constans.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Widgts/Home viwe Body.dart';

class HomeViwe extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,

      body:SafeArea(child:HomeViweBody(),

      ),


    );
  }

}
