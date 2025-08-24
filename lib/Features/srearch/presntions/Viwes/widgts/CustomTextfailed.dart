import 'package:flutter/material.dart';

class CustomeTextFailed  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return TextField(

      decoration: InputDecoration(

        hintText: "Search",

        label: Text("Enter Book Name"),
        suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.search_rounded)),
        border: bulidborder(Colors.white),
        focusedBorder: bulidborder(Colors.green),
        enabledBorder:bulidborder (Colors.blue),
      ),
    );
    throw UnimplementedError();
  }

  OutlineInputBorder bulidborder ([color ]){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: color,
      ),


    );

  }




}
