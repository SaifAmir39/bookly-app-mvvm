import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Home/Prasntions/Manger/Cubits/Fetch Samiler book Cubit/Fetch Samiler book State.dart';
import '../widgts/Book DatileVIWEbody.dart' show bookviwebody;

class bookDatileViwe extends StatefulWidget{
 final BookModle bookModle;
 bookDatileViwe({required this.bookModle});
  @override
  State<bookDatileViwe> createState() => _bookDatileViweState();

}


class _bookDatileViweState extends State<bookDatileViwe> {
  @override
  void initState() {
    BlocProvider.of<FeaturedBooksSamilrCubit>(context).FeaturedSamilerBooks(
     category:  widget.bookModle.volumeInfo!.categories![0],
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      bookviwebody(bookModle:widget.bookModle),






    );
  }
}