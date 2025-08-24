import 'package:booklyapp/Features/Home/data/repos/Home%20repos%20Implementions.dart';
import 'package:booklyapp/core/utlites/Api%20Services.dart';
import 'package:booklyapp/core/utlites/Service%20Locator.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:booklyapp/core/utlites/App%20route.dart';
import 'Constans.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Features/Home/Prasntions/Manger/Cubits/Featured  Books Cubit/Featured Books Cubit.dart';
import 'Features/Home/Prasntions/Manger/Cubits/Featured Newst Books Cubit/Featured Newst Books Cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) =>
                  FeaturedBooksCubit(Homerepoimplemention(Apiservices()))..FeaturedBooks(),
        ),
        BlocProvider(create: (context)=>FeaturednewstBooksCubit(Homerepoimplemention(Apiservices()))..FeaturedNewstBooks()),
      ],

      child: MaterialApp.router(
        routerConfig: AppRouert.router,

        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          brightness: Brightness.dark,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),

          scaffoldBackgroundColor: kPrimaryColor,
        ),
      ),
    );
  }
}
