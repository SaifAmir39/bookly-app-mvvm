import 'package:bloc/bloc.dart';
import 'package:booklyapp/Features/Home/data/repos/Home_repo.dart';


import 'featured books cubit Stats.dart';

class FeaturedBooksCubit extends Cubit<featuredbookscubitStates> {
  FeaturedBooksCubit(this.homerepoes) : super(initialStatebooks() );

  final Homerepoes homerepoes;


  Future<void>FeaturedBooks()async{
    emit(featuredbookscubitLoadeingState());

    var result=await homerepoes.fetchBestsallerbooks();

    result.fold(
        (Failer){
          emit(featuredbookscubitfailedStates(Failer.errormasge()));
    }  ,(bookslist){
       emit(featuredbookscubitsecussStates(bookslist));
       
    } );
    


  }



}