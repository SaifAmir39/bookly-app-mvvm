import 'package:booklyapp/Features/Home/Prasntions/Manger/Cubits/Fetch%20Samiler%20book%20Cubit/FetchSamilerbook.dart';
import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utlites/Eroormasge.dart';
import '../../../../core/utlites/Loadding indector.dart';
import '../../../Home/Prasntions/Manger/Cubits/Fetch Samiler book Cubit/Fetch Samiler book State.dart';
import '../../../Home/Prasntions/Viwes/Widgts/Custome List Viwe.dart';

class Listviwebooksdatelis extends StatelessWidget {
final BookModle bookModle;
Listviwebooksdatelis({required this.bookModle});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder< FeaturedBooksSamilrCubit,FetchSamilerbookState>(
  builder: (context, state) {

        if (state is   FetchSamilerbookcubitsecussStates ){
          return SizedBox(
              height: MediaQuery.of(context).size.height * .15,

  child:     ListView.builder(

          scrollDirection: Axis.horizontal,
          itemCount: state.bookslist.length,
          itemBuilder:
              (context,index){
            return Padding(padding: EdgeInsets.symmetric(horizontal: 5),
              child:  CustomeListViweiteam(imageurl:state.bookslist[index].volumeInfo!.imageLinks.thumbnail?? ""),
            );
          }
      ),
          );
    }
        else if (state is FetchSamilerbookcubitLoadeingState){
          return SizedBox(
            height: MediaQuery.of(context).size.height * .15,
child: Loadingindector(),

          );

    }
        else{
return ErrorMasage();
    };





  },
);
    throw UnimplementedError();
  }

}