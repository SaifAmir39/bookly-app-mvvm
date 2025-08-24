import 'package:booklyapp/Features/Splash/Presantion/Viwes/widgets/Custome%20App%20Bar.dart';
import 'package:booklyapp/core/utlites/Styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:booklyapp/Features/Home/Prasntions/Viwes/Widgts/Custome listviwe Best Salier.dart';
import 'Feater Listviwe.dart';

class HomeViweBody extends StatelessWidget{
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body:
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     CustomeAppBar(),





                    FusterListviwe(),
                    SizedBox(
                      height: 50,

                    ),
                    Padding(padding:EdgeInsets.symmetric(horizontal: 30),
                      child:  Text("Best Seller",
                        style: Styles.titleMedium,
                      ),
                    ),



                    SizedBox(
                      height: 20,
                    ),











                  ],
                ),


              ),

              SliverFillRemaining(
                child:Padding(padding: EdgeInsets.symmetric(horizontal: 30),

    child:CustomelistviweBestSalier(),

              ),

              ),

            ],
          ),

















    );

  }
}

