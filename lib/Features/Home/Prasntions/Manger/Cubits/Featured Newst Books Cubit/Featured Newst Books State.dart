import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';


abstract class  featurednewtsbookscubitStates {}

class initialStatenewtsbooks extends featurednewtsbookscubitStates{}
class  featuredbookscubitLoadeingState extends featurednewtsbookscubitStates {}
class  featuredbookscubitsecussStates extends  featurednewtsbookscubitStates {
  final List<BookModle> bookslist ;
  featuredbookscubitsecussStates(this.bookslist);

}
class  featuredbookscubitfailedStates extends featurednewtsbookscubitStates  {
  featuredbookscubitfailedStates(String errormasge);
}