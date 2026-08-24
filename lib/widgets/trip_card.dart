import 'package:flutter/material.dart';

import '../models/ride.dart';

import '../theme/app_colors.dart';



class TripCard extends StatelessWidget {


  final Ride ride;

  final VoidCallback onTap;



  const TripCard({

    super.key,

    required this.ride,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context) {


    return GestureDetector(

      onTap:onTap,


      child:Container(

        padding:
        const EdgeInsets.all(20),


        decoration:BoxDecoration(

          color:
          Colors.white,

          borderRadius:
          BorderRadius.circular(24),


          boxShadow:[


            BoxShadow(

              color:
              Colors.black.withValues(alpha:0.04),

              blurRadius:15,

              offset:
              const Offset(0,8),

            )


          ],


        ),



        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            Row(

              children:[



                Container(

                  width:52,

                  height:52,


                  decoration:BoxDecoration(

                    color:
                    AppColors.primary.withValues(alpha:0.12),

                    shape:
                    BoxShape.circle,

                  ),



                  child:const Icon(

                    Icons.motorcycle,

                    color:
                    AppColors.primary,

                  ),

                ),




                const SizedBox(width:15),




                Expanded(

                  child:Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children:[



                      Text(

                        ride.driverName,

                        style:const TextStyle(

                          fontSize:17,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      const SizedBox(height:4),



                      Text(

                        ride.date,

                        style:const TextStyle(

                          color:
                          Colors.grey,

                          fontSize:13,

                        ),

                      ),


                    ],

                  ),

                )



              ],

            ),




            const SizedBox(height:20),




            Row(

              children:[



                const Icon(

                  Icons.circle,

                  color:
                  Colors.green,

                  size:12,

                ),



                const SizedBox(width:10),



                Expanded(

                  child:Text(

                    ride.origin,

                    style:const TextStyle(

                      fontWeight:
                      FontWeight.w600,

                    ),

                  ),

                )


              ],

            ),




            const Padding(

              padding:
              EdgeInsets.only(left:5),

              child:Icon(

                Icons.more_vert,

                size:18,

                color:
                Colors.grey,

              ),

            ),




            Row(

              children:[



                const Icon(

                  Icons.location_on,

                  color:
                  Colors.red,

                  size:16,

                ),



                const SizedBox(width:10),



                Expanded(

                  child:Text(

                    ride.destination,

                    style:const TextStyle(

                      color:
                      Colors.black87,

                    ),

                  ),

                )


              ],

            ),



          ],


        ),


      ),


    );


  }


}