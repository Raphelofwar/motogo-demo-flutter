import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class SearchTripCard extends StatelessWidget {


  final VoidCallback onTap;



  const SearchTripCard({

    super.key,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context){


    return GestureDetector(

      onTap:onTap,


      child:Container(

        padding:
        const EdgeInsets.all(22),


        decoration:BoxDecoration(

          gradient:
          const LinearGradient(

            colors:[

              AppColors.primary,

              AppColors.primaryDark,

            ],

          ),


          borderRadius:
          BorderRadius.circular(28),


          boxShadow:[

            BoxShadow(

              color:
              AppColors.primary.withValues(alpha:0.25),

              blurRadius:25,

              offset:
              const Offset(0,12),

            )

          ],


        ),



        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            const Text(

              "¿A dónde quieres ir?",

              style:TextStyle(

                color:
                Colors.white70,

                fontSize:15,

              ),

            ),




            const SizedBox(height:8),




            const Text(

              "Solicita una moto ahora",

              style:TextStyle(

                color:
                Colors.white,

                fontSize:23,

                fontWeight:
                FontWeight.w800,

              ),

            ),




            const SizedBox(height:20),




            Container(

              padding:
              const EdgeInsets.all(15),



              decoration:BoxDecoration(

                color:
                Colors.white,


                borderRadius:
                BorderRadius.circular(18),

              ),



              child:Row(

                children:[



                  const Icon(

                    Icons.search,

                    color:
                    AppColors.primary,

                  ),



                  const SizedBox(width:12),



                  const Expanded(

                    child:Text(

                      "Buscar destino",

                      style:TextStyle(

                        color:
                        Colors.grey,

                        fontWeight:
                        FontWeight.w600,

                      ),

                    ),

                  ),




                  Container(

                    width:36,

                    height:36,


                    decoration:const BoxDecoration(

                      color:
                      AppColors.primary,

                      shape:
                      BoxShape.circle,

                    ),



                    child:const Icon(

                      Icons.arrow_forward,

                      color:
                      Colors.white,

                      size:20,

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