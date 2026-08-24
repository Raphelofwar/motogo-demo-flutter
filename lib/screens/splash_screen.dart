import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/motogo_logo.dart';

import 'main_navigation_screen.dart';



class SplashScreen extends StatefulWidget {


  const SplashScreen({

    super.key,

  });



  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();


}



class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {



  late AnimationController _controller;


  late Animation<double> _fade;


  late Animation<double> _scale;


  late Animation<Offset> _slide;




  @override
  void initState() {

    super.initState();



    _controller = AnimationController(

      vsync: this,

      duration:
      const Duration(milliseconds:1600),

    );



    _fade = Tween<double>(

      begin:0,

      end:1,

    ).animate(

      CurvedAnimation(

        parent:_controller,

        curve:
        Curves.easeIn,

      ),

    );



    _scale = Tween<double>(

      begin:0.75,

      end:1,

    ).animate(

      CurvedAnimation(

        parent:_controller,

        curve:
        Curves.easeOutBack,

      ),

    );



    _slide = Tween<Offset>(

      begin:
      const Offset(0,0.15),

      end:
      Offset.zero,

    ).animate(

      CurvedAnimation(

        parent:_controller,

        curve:
        Curves.easeOut,

      ),

    );



    _controller.forward();



    Timer(

      const Duration(seconds:3),

          (){


        if(!mounted)return;



        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder:(context)=>

            const MainNavigationScreen(),

          ),

        );


      },

    );


  }





  @override
  void dispose(){

    _controller.dispose();

    super.dispose();

  }







  @override
  Widget build(BuildContext context){



    return Scaffold(

      backgroundColor:
      AppColors.background,



      body:
      Container(

        width:
        double.infinity,


        height:
        double.infinity,



        decoration:
        const BoxDecoration(

          gradient:
          LinearGradient(

            colors:[


              Color(0xFFF8FAFC),

              Color(0xFFEFF3F8),


            ],



            begin:
            Alignment.topCenter,



            end:
            Alignment.bottomCenter,


          ),


        ),




        child:
        SafeArea(



          child:
          Center(



            child:
            FadeTransition(



              opacity:
              _fade,



              child:
              SlideTransition(



                position:
                _slide,



                child:
                ScaleTransition(



                  scale:
                  _scale,



                  child:
                  Column(



                    mainAxisAlignment:
                    MainAxisAlignment.center,



                    children:[



                      Container(



                        padding:
                        const EdgeInsets.all(25),



                        decoration:
                        BoxDecoration(



                          color:
                          Colors.white,



                          borderRadius:
                          BorderRadius.circular(30),



                          boxShadow:[



                            BoxShadow(



                              color:
                              Colors.black.withValues(alpha:0.06),



                              blurRadius:
                              30,



                              offset:
                              const Offset(0,15),



                            ),



                          ],



                        ),




                        child:
                        const MotoGoLogo(



                          width:
                          200,



                        ),



                      ),





                      const SizedBox(height:30),





                      const Text(



                        "Tu viaje, más rápido",



                        style:
                        TextStyle(



                          fontSize:
                          18,



                          fontWeight:
                          FontWeight.w700,



                          color:
                          AppColors.dark,



                        ),



                      ),





                      const SizedBox(height:8),





                      Text(



                        "Movilidad inteligente en dos ruedas",



                        style:
                        AppTextStyles.subtitle,



                      ),





                      const SizedBox(height:35),





                      SizedBox(



                        width:
                        140,



                        child:
                        ClipRRect(



                          borderRadius:
                          BorderRadius.circular(20),



                          child:
                          const LinearProgressIndicator(



                            minHeight:
                            6,



                            backgroundColor:
                            Color(0xFFE1E7EF),



                            valueColor:
                            AlwaysStoppedAnimation(



                              AppColors.primary,



                            ),



                          ),



                        ),



                      ),




                    ],



                  ),



                ),



              ),



            ),



          ),



        ),



      ),



    );



  }


}