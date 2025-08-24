import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';

import '../Featured  Books Cubit/featured books cubit Stats.dart';

abstract class  FetchSamilerbookState {}

class initialStatebooks extends FetchSamilerbookState{}
class FetchSamilerbookcubitLoadeingState extends FetchSamilerbookState {}
class  FetchSamilerbookcubitsecussStates extends  FetchSamilerbookState {
  final List<BookModle> bookslist ;
  FetchSamilerbookcubitsecussStates({required this.bookslist});

}
class  FetchSamilerbookcubitfailedStates extends featuredbookscubitStates  {
  FetchSamilerbookcubitfailedStates(String errormasge);
}