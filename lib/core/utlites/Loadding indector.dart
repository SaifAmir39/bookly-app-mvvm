import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
class Loadingindector extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return LoadingIndicator(
        indicatorType: Indicator.ballPulseSync	, 
        colors: const [Colors.white],       
        strokeWidth: 2,                     
        backgroundColor: Colors.transparent,      
        pathBackgroundColor: Colors.black,   
    );
  }

}