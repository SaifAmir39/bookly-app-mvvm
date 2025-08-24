import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utlites/Styles.dart';

import 'CustomTextfailed.dart';
import 'ListviweRusltsearch.dart';

class SearchViweBody extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
return Container(
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 16),
    child:CustomScrollView(

      slivers: [
        SliverToBoxAdapter(
          child: Column(
        children: [
          CustomeTextFailed(),
          SizedBox(
            height: 24,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Search Reslut",
              style: Styles.titleMedium,
            ),
          ),
          ],
          ),





    ),



        SliverFillRemaining(
          child:listviwerusletsearch(),

        ),

      ],


    ),
  ),
  );


    throw UnimplementedError();
  }

}

