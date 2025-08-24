
import 'package:flutter/cupertino.dart';
import 'package:booklyapp/core/utlites/Asstes.dart';

import 'package:go_router/go_router.dart';


class SplashViweBody extends StatefulWidget{
  @override
  State<SplashViweBody> createState() => _SplashViweBodyState();
}

class _SplashViweBodyState extends State<SplashViweBody> with TickerProviderStateMixin  {
  late AnimationController animationController;
  late Animation <Offset>Seladinganimation;


  @override
  void initState() {
    super.initState();


    anamtionsliding();

    navgatetohome();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,


      children: [
        Image.asset(Assets().imagelogo),
        SizedBox(
          height: 6,
        ),
        SlideTransition(
          position:Seladinganimation,
          child: Text("Read Free Booxs",
          textAlign: TextAlign.center,
          
          ),
        ),



      ],
    );


  }

  anamtionsliding(){
    animationController =AnimationController(
      vsync:this,
      duration: Duration(seconds: 2),

    );
    Seladinganimation=Tween<Offset>(begin: Offset(0, 10),end:(Offset.zero)).animate(animationController);
    animationController.forward();
    Seladinganimation.addListener((){
      setState(() {

      });

    });



  }
  navgatetohome(){
    Future.delayed(Duration(seconds: 3),(){
      GoRouter.of(context).push("/HomeViwe");




    });

  }
}