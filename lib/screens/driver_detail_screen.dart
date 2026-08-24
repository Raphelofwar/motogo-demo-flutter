import 'package:flutter/material.dart';

import '../models/driver.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import 'ride_confirmation_screen.dart';



class DriverDetailScreen extends StatelessWidget {


  final Driver driver;



  const DriverDetailScreen({

    super.key,

    required this.driver,

  });



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor: AppColors.background,



      appBar: AppBar(

        backgroundColor: Colors.white,

        foregroundColor: Colors.black,

        elevation: 0,

        title: const Text(

          "Conoce a tu conductor",

          style: TextStyle(

            fontWeight: FontWeight.bold,

          ),

        ),

      ),



      body: SingleChildScrollView(


        padding: const EdgeInsets.all(24),


        child: Column(


          crossAxisAlignment: CrossAxisAlignment.center,


          children: [



            const SizedBox(height: 10),



            Container(

              width: 110,

              height: 110,

              decoration: BoxDecoration(

                color: AppColors.primary.withValues(alpha:0.15),

                shape: BoxShape.circle,

              ),


              child: const Icon(

                Icons.motorcycle,

                size: 55,

                color: AppColors.primary,

              ),

            ),



            const SizedBox(height:20),



            Text(

              driver.name,

              style: AppTextStyles.headlineMedium,

            ),



            const SizedBox(height:6),



            Text(

              driver.bike,

              style: AppTextStyles.body,

            ),




            const SizedBox(height:25),




            Container(

              width: double.infinity,

              padding: const EdgeInsets.all(24),


              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(26),

              ),



              child: Column(

                children: [



                  Row(

                    mainAxisAlignment: MainAxisAlignment.center,


                    children: [



                      const Icon(

                        Icons.star,

                        color: Colors.amber,

                        size:35,

                      ),



                      const SizedBox(width:10),



                      Text(

                        driver.rating.toString(),

                        style: const TextStyle(

                          fontSize:32,

                          fontWeight:FontWeight.bold,

                        ),

                      ),

                    ],

                  ),



                  const SizedBox(height:25),



                  _DriverInfo(

                    icon: Icons.verified,

                    text:"Conductor verificado",

                  ),



                  _DriverInfo(

                    icon: Icons.route,

                    text:"${driver.distance} de distancia",

                  ),



                  _DriverInfo(

                    icon: Icons.timer,

                    text:"Llega en ${driver.time}",

                  ),



                  _DriverInfo(

                    icon: Icons.history,

                    text:"${driver.completedTrips} viajes realizados",

                  ),



                ],

              ),

            ),




            const SizedBox(height:25),




            Text(

              driver.price,

              style: const TextStyle(

                fontSize:30,

                color:AppColors.primary,

                fontWeight:FontWeight.bold,

              ),

            ),




            const SizedBox(height:25),




            SizedBox(

              width:double.infinity,

              height:60,


              child: ElevatedButton(

                onPressed:(){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>

                      RideConfirmationScreen(

                        driver:driver,

                      ),

                    ),

                  );


                },


                style:ElevatedButton.styleFrom(

                  backgroundColor:AppColors.primary,

                  foregroundColor:Colors.white,

                  elevation:0,

                  shape:RoundedRectangleBorder(

                    borderRadius:BorderRadius.circular(20),

                  ),

                ),



                child:const Text(

                  "CONFIRMAR VIAJE",

                  style:TextStyle(

                    fontWeight:FontWeight.bold,

                  ),

                ),

              ),

            ),



            const SizedBox(height:20),


          ],


        ),


      ),


    );


  }


}




class _DriverInfo extends StatelessWidget {


  final IconData icon;

  final String text;



  const _DriverInfo({

    required this.icon,

    required this.text,

  });



  @override
  Widget build(BuildContext context) {


    return Padding(

      padding:const EdgeInsets.only(bottom:16),


      child:Row(

        children:[


          Icon(

            icon,

            color:AppColors.primary,

          ),



          const SizedBox(width:15),



          Text(

            text,

            style:AppTextStyles.body,

          ),


        ],

      ),

    );


  }


}