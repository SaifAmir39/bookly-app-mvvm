import 'package:flutter/cupertino.dart';
import 'package:quickalert/quickalert.dart';
class ErrorMasage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    QuickAlert.show(

        context: context,

        type: QuickAlertType.success,
        title: "Oops",
        text: 'Thare was an error '
            ''
            'Place try again later.',
        textAlignment: TextAlign.center,
        confirmBtnText:"OK",


    );
    throw UnimplementedError();
  }

}

