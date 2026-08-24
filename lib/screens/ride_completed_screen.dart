import 'package:flutter/material.dart';


import '../models/driver.dart';


import '../theme/app_colors.dart';


import 'rating_screen.dart';



class RideCompletedScreen extends StatelessWidget {


  final Driver driver;



  const RideCompletedScreen({

    super.key,

    required this.driver,

  });



  @override
  Widget build(BuildContext context){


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
                  Colors.green.withValues(alpha:0.15),

                  shape:
                  BoxShape.circle,

                ),



                child:const Icon(

                  Icons.check_circle,

                  size:80,

                  color:
                  Colors.green,

                ),

              ),




              const SizedBox(height:25),




              const Text(

                "¡Llegaste a tu destino!",

                style:TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.w800,

                ),

              ),




              const SizedBox(height:12),




              Text(

                "Gracias por viajar con ${driver.name}",

                textAlign:
                TextAlign.center,


                style:const TextStyle(

                  color:
                  Colors.grey,

                  fontSize:16,

                ),

              ),




              const Spacer(),




              SizedBox(

                width:
                double.infinity,


                height:
                58,


                child:ElevatedButton(

                  onPressed:(){



                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(context)=>

                        RatingScreen(

                          driver:
                          driver,

                        ),

                      ),

                    );


                  },


                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    AppColors.primary,

                    foregroundColor:
                    Colors.white,


                    shape:
                    RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(20),

                    ),

                  ),



                  child:const Text(

                    "CALIFICAR VIAJE",

                    style:
                    TextStyle(

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),

                ),

              )


            ],

          ),

        ),

      ),

    );


  }


}