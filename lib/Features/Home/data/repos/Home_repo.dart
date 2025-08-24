import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:booklyapp/core/utlites/Errors.dart';
import 'package:either_dart/either.dart';
abstract class Homerepoes {
 Future<Either<Failer,List<BookModle>>>  fetchBestsallerbooks();
  Future<Either<Failer,List<BookModle>>> fetchHomeBooks();
 Future<Either<Failer,List<BookModle>>> fetchSamilerBooks({required String category});




}
