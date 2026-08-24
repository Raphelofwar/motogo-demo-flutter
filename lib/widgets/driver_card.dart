import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class DriverCard extends StatelessWidget {


  final String name;

  final String bike;

  final String price;

  final String rating;

  final VoidCallback onTap;



  const DriverCard({

    super.key,

    required this.name,

    required this.bike,

    required this.price,

    required this.rating,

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


        ),



        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            Row(

              children:[



                Container(

                  width:65,

                  height:65,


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

                        name,

                        style:const TextStyle(

                          fontSize:18,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),



                      Text(

                        bike,

                        style:const TextStyle(

                          color:
                          Colors.grey,

                        ),

                      )

                    ],

                  ),

                ),




                Text(

                  "⭐ $rating",

                  style:const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                  ),

                )


              ],

            ),



            const SizedBox(height:18),



            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,


              children:[



                const Text(

                  "Tarifa estimada",

                ),



                Text(

                  price,

                  style:const TextStyle(

                    color:
                    AppColors.primary,

                    fontSize:18,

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