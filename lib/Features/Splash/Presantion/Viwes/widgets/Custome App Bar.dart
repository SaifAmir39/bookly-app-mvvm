import 'package:flutter/cupertino.dart';
import 'package:booklyapp/core/utlites/Asstes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class CustomeAppBar extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 50),
      child: Row(
        children: [
          Image.asset(Assets().imagelogo,
          height: 24,
          ),
          Spacer(
            flex: 1,
          ),
          IconButton(onPressed: (){
            GoRouter.of(context).push("/searchViwe");
            
          }, icon: Icon(Icons.search_outlined,
          size: 30,
          ),


          ),





        ],
      ),
    );
  }

}