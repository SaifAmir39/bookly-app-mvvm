import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:booklyapp/core/utlites/Styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Home/Prasntions/Viwes/Widgts/Custome List Viwe.dart';
import '../../../Home/Prasntions/Viwes/Widgts/Rateing widget.dart';

import 'BookActionbutton.dart';
import 'Custome App Bar.dart';
import 'LISTVIWE bOOKDATILES.dart';

class bookviwebody extends StatelessWidget {
 final BookModle bookModle;
  bookviwebody({required this.bookModle});
  @override
  Widget build(BuildContext context) {
    var Wdiths=MediaQuery.of(context).size.width;
    return Scaffold(
      body: Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: ListView(
              children: [
                CustomAppBar(),

            Padding(
              child: CustomeListViweiteam(imageurl: bookModle.volumeInfo!.imageLinks.thumbnail??""),
            padding: EdgeInsets.symmetric(vertical: 24,horizontal: Wdiths * .25),

            ),

                const SizedBox(
                  height: 43,
                ),
                Center(
                  child:  Text(bookModle.volumeInfo!.title!??"",
                    style: Styles.textStyle30.copyWith(
                      fontWeight: FontWeight.w900,

                    ),
                  ),
                ),

                SizedBox(
                  height: 6,
                ),
                Center(
                  child:Opacity(opacity: .7,
                  child: Text(bookModle.volumeInfo!.authors![0]??"",
                    style: Styles.titleMedium.copyWith(

                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ),

                ),
                SizedBox(
                  height: 11,
                ),

                 rateingbooks(rateing:bookModle.volumeInfo!.averageRating?? 0,coumt: bookModle.volumeInfo!.ratingsCount??0,),

                SizedBox(
                  height: 40,
                ),
                BookActionbutton(),
                SizedBox(
                  height: 50,
                  
                ),
                
                Align(
                  alignment:Alignment.topLeft ,
                  child: Text("You can also like",
                  style:Styles.textStyle16.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),

                Listviwebooksdatelis(bookModle: bookModle,),
                SizedBox(
                  height: 45,

                ),


                



              ],

            ),
          )),

    );
    throw UnimplementedError();
  }


}