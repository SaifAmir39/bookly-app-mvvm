import 'package:flutter/cupertino.dart';


class listviwerusletsearch extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 15,

        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder:(context,index){

          return Padding(

            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text("saif"),
          );
        }

    );
    throw UnimplementedError();
  }

}