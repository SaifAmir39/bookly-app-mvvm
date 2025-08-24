import 'package:bloc/bloc.dart';
import 'package:booklyapp/Features/Home/Prasntions/Manger/Cubits/Featured%20Newst%20Books%20Cubit/Featured%20Newst%20Books%20State.dart';
import 'package:booklyapp/Features/Home/data/repos/Home_repo.dart';




class FeaturednewstBooksCubit extends Cubit<featurednewtsbookscubitStates> {
  FeaturednewstBooksCubit(this.homerepoes) : super(initialStatenewtsbooks());

  final Homerepoes homerepoes;


  Future<void>FeaturedNewstBooks()async{
    emit(featuredbookscubitLoadeingState() );

    var result=await homerepoes.fetchHomeBooks();

    result.fold(
            (Failer){
          emit( featuredbookscubitfailedStates(Failer.errormasge()));
        }  ,(bookslist){
      emit( featuredbookscubitsecussStates(bookslist));

    } );



  }



}