import 'package:flutter/material.dart';


import '../theme/app_colors.dart';

import '../theme/app_text_styles.dart';


import '../data/drivers_data.dart';


import '../widgets/search_trip_card.dart';

import '../widgets/recommended_driver_card.dart';



import 'location_picker_screen.dart';

import 'driver_detail_screen.dart';



class HomeScreen extends StatelessWidget {


  const HomeScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){



    return Scaffold(

      backgroundColor:
      AppColors.background,



      body:SafeArea(

        child:SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),



          child:Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,


            children:[



              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,


                children:[



                  Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children:[



                      const Text(

                        "Hola 👋",

                        style:
                        TextStyle(

                          color:
                          Colors.grey,

                          fontSize:16,

                        ),

                      ),




                      const SizedBox(height:5),




                      Text(

                        "¿Listo para moverte?",

                        style:
                        AppTextStyles.headlineMedium,

                      ),



                    ],

                  ),




                  Container(

                    width:52,

                    height:52,


                    decoration:const BoxDecoration(

                      color:
                      Colors.white,

                      shape:
                      BoxShape.circle,

                    ),



                    child:const Icon(

                      Icons.notifications_none,

                      color:
                      AppColors.primary,

                    ),

                  )


                ],

              ),




              const SizedBox(height:30),




              SearchTripCard(

                onTap:(){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>

                      const LocationPickerScreen(),

                    ),

                  );


                },

              ),




              const SizedBox(height:30),




              const Text(

                "Accesos rápidos",

                style:TextStyle(

                  fontSize:20,

                  fontWeight:
                  FontWeight.w800,

                ),

              ),




              const SizedBox(height:15),




              Row(

                children:[



                  Expanded(

                    child:_QuickAction(

                      icon:
                      Icons.flash_on,

                      text:
                      "Viaje rápido",

                    ),

                  ),




                  const SizedBox(width:12),




                  Expanded(

                    child:_QuickAction(

                      icon:
                      Icons.favorite,

                      text:
                      "Favoritos",

                    ),

                  )



                ],

              ),




              const SizedBox(height:32),




              const Text(

                "Conductores disponibles",

                style:TextStyle(

                  fontSize:20,

                  fontWeight:
                  FontWeight.w800,

                ),

              ),




              const SizedBox(height:15),




              ...drivers.take(3).map((driver){



                return Padding(

                  padding:
                  const EdgeInsets.only(bottom:15),



                  child:RecommendedDriverCard(

                    name:
                    driver.name,


                    bike:
                    driver.bike,


                    rating:
                    driver.rating.toString(),



                    onTap:(){


                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:(context)=>

                          DriverDetailScreen(

                            driver:
                            driver,

                          ),

                        ),

                      );


                    },


                  ),

                );


              })



            ],

          ),

        ),

      ),

    );


  }

}




class _QuickAction extends StatelessWidget {


  final IconData icon;

  final String text;



  const _QuickAction({

    required this.icon,

    required this.text,

  });



  @override
  Widget build(BuildContext context){


    return Container(

      padding:
      const EdgeInsets.all(18),



      decoration:BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(20),

      ),



      child:Column(

        children:[



          Icon(

            icon,

            color:
            AppColors.primary,

          ),



          const SizedBox(height:8),



          Text(

            text,

            style:const TextStyle(

              fontWeight:
              FontWeight.w600,

            ),

          )


        ],

      ),

    );


  }


}