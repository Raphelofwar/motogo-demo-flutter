import 'package:flutter/material.dart';

import '../models/driver.dart';

import '../theme/app_colors.dart';

import '../widgets/primary_button.dart';

import 'ride_active_screen.dart';



class DriverFoundScreen extends StatelessWidget {


  final Driver driver;



  const DriverFoundScreen({

    super.key,

    required this.driver,

  });



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
      AppColors.background,



      body:SafeArea(

        child:Padding(

          padding:
          const EdgeInsets.all(24),



          child:Column(

            children:[



              const Spacer(),



              Container(

                width:120,

                height:120,


                decoration:BoxDecoration(

                  color:
                  Colors.green.withValues(alpha:0.12),

                  shape:
                  BoxShape.circle,

                ),



                child:const Icon(

                  Icons.check_circle_rounded,

                  color:
                  Colors.green,

                  size:75,

                ),

              ),




              const SizedBox(height:30),




              const Text(

                "¡Conductor encontrado!",

                textAlign:
                TextAlign.center,


                style:TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.w800,

                ),

              ),




              const SizedBox(height:20),




              Container(

                width:double.infinity,

                padding:
                const EdgeInsets.all(22),



                decoration:BoxDecoration(

                  color:
                  Colors.white,

                  borderRadius:
                  BorderRadius.circular(25),

                ),



                child:Column(

                  children:[



                    CircleAvatar(

                      radius:35,

                      backgroundColor:
                      AppColors.primary.withValues(alpha:0.15),


                      child:const Icon(

                        Icons.motorcycle,

                        color:
                        AppColors.primary,

                        size:35,

                      ),

                    ),



                    const SizedBox(height:15),



                    Text(

                      driver.name,

                      style:const TextStyle(

                        fontSize:20,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),




                    const SizedBox(height:5),



                    Text(

                      driver.bike,

                      style:const TextStyle(

                        color:
                        Colors.grey,

                      ),

                    ),




                    const SizedBox(height:15),




                    Text(

                      "⭐ ${driver.rating}",

                      style:const TextStyle(

                        fontSize:18,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),


                  ],

                ),

              ),





              const Spacer(),




              PrimaryButton(

                text:"INICIAR VIAJE",

                icon:
                Icons.navigation_rounded,


                onPressed:(){



                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>

                      RideActiveScreen(

                        driver:
                        driver,

                      ),

                    ),

                  );


                },

              )



            ],

          ),

        ),

      ),

    );


  }


}