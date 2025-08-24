import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CustomeListViweiteam extends StatelessWidget {
  final String imageurl;
  CustomeListViweiteam({required this.imageurl});

  @override
  Widget build(BuildContext context) {



    return ClipRRect(
      borderRadius: BorderRadius.circular(44),
      child: AspectRatio(
        aspectRatio: 2.4 / 4,
        child: CachedNetworkImage(
          imageUrl: imageurl,
          imageBuilder: (context, imageProvider) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.cover,
              ),
            ),
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),
      ),
    );


    throw UnimplementedError();
  }
}







