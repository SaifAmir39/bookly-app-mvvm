import 'package:booklyapp/Features/Home/Prasntions/Manger/Cubits/Featured%20Newst%20Books%20Cubit/Featured%20Newst%20Books%20Cubit.dart';
import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utlites/Eroormasge.dart';
import '../../../../../core/utlites/Loadding indector.dart';
import '../../Manger/Cubits/Featured Newst Books Cubit/Featured Newst Books State.dart';
import 'Best saler Iteam.dart';

class CustomelistviweBestSalier extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturednewstBooksCubit,  featurednewtsbookscubitStates >(
      builder: (context, state) {
        if(state is featuredbookscubitsecussStates){
          return ListView.builder(
              itemCount: state.bookslist.length,

              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Padding(

                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: BestSalerItem(bookModle: state.bookslist[index],),
                );
              }

          );

        }
        if(state is featuredbookscubitfailedStates){
        return ErrorMasage();
        }
        else{
          return SizedBox(
            height: MediaQuery.of(context).size.height * .5,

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

