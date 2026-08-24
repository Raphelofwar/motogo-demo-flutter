import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class RecommendedDriverCard extends StatelessWidget {


  final String name;

  final String bike;

  final String rating;

  final VoidCallback onTap;



  const RecommendedDriverCard({

    super.key,

    required this.name,

    required this.bike,

    required this.rating,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context){



    return GestureDetector(

      onTap:onTap,


      child:Container(

        padding:
        const EdgeInsets.all(18),


        decoration:BoxDecoration(

          color:
          Colors.white,


          borderRadius:
          BorderRadius.circular(24),


          boxShadow:[

            BoxShadow(

              color:
              Colors.black.withValues(alpha:0.05),

              blurRadius:20,

            )

          ],


        ),



        child:Row(

          children:[



            Container(

              width:60,

              height:60,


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

                size:32,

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

                      fontSize:17,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),




                  const SizedBox(height:4),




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




            Container(

              padding:
              const EdgeInsets.symmetric(

                horizontal:10,

                vertical:8,

              ),



              decoration:BoxDecoration(

                color:
                Colors.amber.withValues(alpha:0.15),

                borderRadius:
                BorderRadius.circular(15),

              ),



              child:Row(

                children:[



                  const Icon(

                    Icons.star,

                    size:16,

                    color:
                    Colors.amber,

                  ),



                  const SizedBox(width:4),



                  Text(

                    rating,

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

      ),

    );


  }


}