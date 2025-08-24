import 'package:bloc/bloc.dart';
import 'package:booklyapp/Features/Home/data/repos/Home_repo.dart';

import 'FetchSamilerbook.dart';




class FeaturedBooksSamilrCubit extends Cubit<FetchSamilerbookState> {
  FeaturedBooksSamilrCubit(this.homerepoes ) : super(initialStatebooks());

  final Homerepoes homerepoes;


  Future<void>FeaturedSamilerBooks({ required String category})async{
    emit(FetchSamilerbookcubitLoadeingState());

    var result=await homerepoes.fetchSamilerBooks(category: category);

    result.fold(
            (Failer){
          emit(FetchSamilerbookcubitfailedStates(Failer.errormasge()) as FetchSamilerbookState);
        }  ,(bookslist){
     emit(FetchSamilerbookcubitsecussStates(bookslist: bookslist));

    } );



  }



}