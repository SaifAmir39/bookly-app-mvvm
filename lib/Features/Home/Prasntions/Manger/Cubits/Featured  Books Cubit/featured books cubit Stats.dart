import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';

abstract class  featuredbookscubitStates {}

class initialStatebooks extends featuredbookscubitStates{}
class  featuredbookscubitLoadeingState extends featuredbookscubitStates {}
class  featuredbookscubitsecussStates extends  featuredbookscubitStates {
final List<BookModle> bookslist ;
featuredbookscubitsecussStates(this.bookslist);

}
class  featuredbookscubitfailedStates extends featuredbookscubitStates  {
  featuredbookscubitfailedStates(String errormasge);
}