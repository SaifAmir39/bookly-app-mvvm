import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:booklyapp/core/utlites/Api%20Services.dart';

import 'package:booklyapp/core/utlites/Errors.dart';
import 'package:either_dart/either.dart';

import 'package:either_dart/src/either.dart';

import 'Home_repo.dart';
class Homerepoimplemention implements Homerepoes{
   final Apiservices apiservices;
   Homerepoimplemention(this.apiservices);
  @override
  Future<Either<Failer,List<BookModle>>> fetchBestsallerbooks()async {
    try {
      Map<String ,dynamic>  dataresponse = await apiservices.Get(
          endpoint: "volumes?Filtering=free-ebooks&Sorting=newest&q=subject :romance");

      List<BookModle> bookslist = [];

      for (var item in dataresponse["items"]) {
bookslist.add(BookModle.fromJson(item));

      }
      return Right(bookslist);
    }

    catch(e){
    return Left(Failer as Failer);

    }


  }

  @override
  Future<Either<Failer,List<BookModle>>> fetchHomeBooks() async {

    try {
      Map<String ,dynamic>  dataresponse = await apiservices.Get(
          endpoint: "volumes?Filtering=free-ebooks&q=subject : ");

      List<BookModle> bookslist = [];

      for (var item in dataresponse["items"]) {
        bookslist.add(BookModle.fromJson(item));

      }
      return Right(bookslist);
    }

    catch(e){
      return Left(Failer as Failer);

    }


  }

  @override
  Future<Either<Failer, List<BookModle>>> fetchSamilerBooks({required String category}) async {

    try {
      Map<String ,dynamic>  dataresponse = await apiservices.Get(
          endpoint: "volumes?Filtering=free-ebooks&Sorting=relevance&q=subject :$category");

      List<BookModle> bookslist = [];

      for (var item in dataresponse["items"]) {
        bookslist.add(BookModle.fromJson(item));

      }
      return Right(bookslist);
    }

    catch(e){
      return Left(Failer as Failer);

    }


  }


}
