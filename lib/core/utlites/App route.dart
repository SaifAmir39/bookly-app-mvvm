import 'package:booklyapp/Features/Home/Prasntions/Manger/Cubits/Fetch%20Samiler%20book%20Cubit/Fetch%20Samiler%20book%20State.dart';
import 'package:booklyapp/Features/Home/Prasntions/Viwes/Home%20Viwe.dart';
import 'package:booklyapp/Features/Home/data/Modles/BookModle.dart';
import 'package:booklyapp/Features/Home/data/repos/Home%20repos%20Implementions.dart';
import 'package:booklyapp/core/utlites/Api%20Services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../Features/Book datles/prasntion/Viwes/Book Detaile.dart';
import '../../Features/Splash/Presantion/Viwes/Splash Viwe.dart';
import '../../Features/srearch/presntions/Viwes/SearchPage.dart';

abstract class AppRouert {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) => SplashViwe(),
      ),
      GoRoute(
        path: "/HomeViwe",
        builder: (context, state) => HomeViwe(),

      ),
      GoRoute(path: "/bookDatileViwe",
        builder: (contxt, state) =>
            BlocProvider(
              create: (context) => FeaturedBooksSamilrCubit(Homerepoimplemention(Apiservices())),
              child: bookDatileViwe(
               bookModle:  state.extra as BookModle ,
              ),
            ),

      ),
      GoRoute(path: "/searchViwe",
        builder: (contxt, state) => searchViwe(),

      ),


    ],

  );


}



