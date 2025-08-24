import 'package:booklyapp/core/utlites/App%20route.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../../Manger/Cubits/Featured  Books Cubit/Featured Books Cubit.dart';
import 'Custome List Viwe.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utlites/Eroormasge.dart';
import '../../../../../core/utlites/Loadding indector.dart';
import '../../Manger/Cubits/Featured  Books Cubit/featured books cubit Stats.dart';
class FusterListviwe extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
   return BlocBuilder<FeaturedBooksCubit,featuredbookscubitStates>(
  builder: (context, state) {
    if(state is featuredbookscubitsecussStates){
      return SizedBox(
        height: MediaQuery.of(context).size.height * .25,
        child: ListView.builder(

            scrollDirection: Axis.horizontal,
            itemCount: state.bookslist.length,
            itemBuilder:
                (context,index){
              return Padding(padding: EdgeInsets.symmetric(vertical: 2,horizontal: 16),
                child:GestureDetector(
                  onTap: (){
                    GoRouter.of(context).push("/bookDatileViwe",
                        extra:state.bookslist[index]);
                  },
                  child: CustomeListViweiteam( imageurl: state.bookslist[index].volumeInfo?.imageLinks.thumbnail??"" ),
                ),

              );
            }
        ),
      );
    }
    else if(state is featuredbookscubitfailedStates){
    return ErrorMasage();


    }
    else{
      return SizedBox(
          height: MediaQuery.of(context).size.height * .25,

    child:Center(
      child:  Loadingindector(),
    ),


    );
    }
  },
);
    throw UnimplementedError();
  }

}