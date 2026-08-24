import 'package:flutter/material.dart';

import '../models/ride.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';



class LastTripCard extends StatelessWidget {


  final Ride ride;

  final VoidCallback onTap;



  const LastTripCard({

    super.key,

    required this.ride,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context) {


    return InkWell(

      onTap:onTap,


      borderRadius:
      BorderRadius.circular(22),



      child:Container(

        width:
        double.infinity,


        padding:
        const EdgeInsets.all(20),



        decoration:BoxDecoration(

          color:
          Colors.white,


          borderRadius:
          BorderRadius.circular(22),



          boxShadow:[


            BoxShadow(

              color:
              Colors.black.withValues(alpha:0.05),

              blurRadius:15,

            )


          ],


        ),



        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,


              children:[



                Text(

                  "Último viaje",

                  style:
                  AppTextStyles.title,

                ),



                const Icon(

                  Icons.arrow_forward_ios,

                  size:16,

                  color:
                  Colors.grey,

                )



              ],

            ),




            const SizedBox(height:15),




            Text(

              ride.driverName,

              style:
              AppTextStyles.headlineMedium,

            ),




            const SizedBox(height:5),




            Text(

              ride.motorcycle,

              style:
              AppTextStyles.body,

            ),




            const SizedBox(height:12),




            Text(

              "📍 ${ride.origin} → 🏁 ${ride.destination}",

            ),




            const SizedBox(height:12),




            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,


              children:[



                Text(

                  ride.price,

                  style:const TextStyle(

                    color:
                    AppColors.primary,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),



                Text(

                  "⭐ ${ride.rating}",

                  style:const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                  ),

                )



              ],

            )



          ],

        ),


      ),


    );


  }


}