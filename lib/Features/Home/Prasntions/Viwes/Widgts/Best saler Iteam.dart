import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../Constans.dart';
import '../../../../../core/utlites/Styles.dart';
import 'Rateing widget.dart';

class BestSalerItem extends StatelessWidget{

final BookModle bookModle;
 BestSalerItem({required this.bookModle});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){

        GoRouter.of(context).push("/bookDatileViwe",
        extra: bookModle,
        );


      },
      child: Container(
        child: Row(

          children: [


            SizedBox(
              height: 125,
              child:   AspectRatio(
                aspectRatio: 2.5/4,
                child:   Container(
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(20),




                  ),
                  child:ClipRRect( 
                    borderRadius: BorderRadius.circular(24),
                  child:  CachedNetworkImage(

                    imageUrl:bookModle.volumeInfo!.imageLinks.thumbnail??"",
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),

                ),
              ),
                  ),
            ),
            SizedBox(
              width: 30,
            ),
            Expanded(child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * .5,
                  child:  Text(bookModle.volumeInfo?.title??"",
                    overflow: TextOverflow.ellipsis,
                    style:Styles.textStyle20,
                  ),
                ),
                SizedBox(
                  height: 3,
                ),
                Text(
                  (bookModle.volumeInfo?.authors != null && bookModle.volumeInfo!.authors!.isNotEmpty)
                      ? bookModle.volumeInfo!.authors![0]
                      : "Unknown Author",
                  style: Styles.textStyle14,
                ),

                SizedBox(
                  height: 3,
                ),

                Row(
                  children: [
                    Text("Free",
                      style: Styles.textStyle20.copyWith(
                        fontFamily: kGTSectraFineRegular,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),

                    rateingbooks(coumt: bookModle.volumeInfo!.ratingsCount ?? (0),rateing: bookModle.volumeInfo!.averageRating??4.8 ,),


                  ],
                ),




              ],
            ),
            ),




          ],
        ),

      ),
    );

    throw UnimplementedError();
  }

}