import 'package:flutter/material.dart';

import '../models/ride.dart';

import '../theme/app_colors.dart';



class TripDetailScreen extends StatelessWidget {


  final Ride ride;



  const TripDetailScreen({

    super.key,

    required this.ride,

  });



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
      AppColors.background,



      appBar:AppBar(

        backgroundColor:
        Colors.white,

        elevation:0,


        title:const Text(

          "Detalle del viaje",

          style:TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),

      ),



      body:SingleChildScrollView(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          children:[



            Container(

              width:100,

              height:100,


              decoration:BoxDecoration(

                color:
                AppColors.primary.withValues(alpha:0.12),

                shape:
                BoxShape.circle,

              ),



              child:const Icon(

                Icons.route_rounded,

                size:55,

                color:
                AppColors.primary,

              ),

            ),




            const SizedBox(height:25),




            Text(

              ride.driverName,

              style:const TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),

            ),




            const SizedBox(height:25),




            Container(

              width:double.infinity,

              padding:
              const EdgeInsets.all(24),



              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(26),

              ),



              child:Column(

                children:[



                  _Info(

                    icon:
                    Icons.my_location,

                    title:
                    "Origen",

                    value:
                    ride.origin,

                  ),




                  _Info(

                    icon:
                    Icons.location_on,

                    title:
                    "Destino",

                    value:
                    ride.destination,

                  ),




                  _Info(

                    icon:
                    Icons.calendar_today,

                    title:
                    "Fecha",

                    value:
                    ride.date,

                  ),



                ],

              ),


            ),





            const SizedBox(height:25),




            Container(

              width:double.infinity,

              padding:
              const EdgeInsets.all(22),



              decoration:BoxDecoration(

                color:
                AppColors.primary,

                borderRadius:
                BorderRadius.circular(24),

              ),



              child:Column(

                children:[



                  const Text(

                    "Total pagado",

                    style:TextStyle(

                      color:
                      Colors.white70,

                    ),

                  ),




                  const SizedBox(height:8),




                  Text(

                    ride.price,

                    style:const TextStyle(

                      color:
                      Colors.white,

                      fontSize:28,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  )


                ],

              ),

            )



          ],

        ),

      ),

    );


  }


}




class _Info extends StatelessWidget {


  final IconData icon;

  final String title;

  final String value;



  const _Info({

    required this.icon,

    required this.title,

    required this.value,

  });



  @override
  Widget build(BuildContext context){


    return Padding(

      padding:
      const EdgeInsets.only(bottom:18),


      child:Row(

        children:[



          Icon(

            icon,

            color:
            AppColors.primary,

          ),



          const SizedBox(width:15),



          Expanded(

            child:Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children:[



                Text(

                  title,

                  style:const TextStyle(

                    color:
                    Colors.grey,

                    fontSize:12,

                  ),

                ),



                Text(

                  value,

                  style:const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                  ),

                )

              ],

            ),

          )



        ],

      ),

    );


  }


}