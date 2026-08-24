import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../data/users_data.dart';

import 'history_screen.dart';
import 'favorites_screen.dart';
import 'about_motogo_screen.dart';



class ProfileScreen extends StatelessWidget {


  const ProfileScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){


    final user = currentUser;



    return Scaffold(

      backgroundColor:
      AppColors.background,



      appBar: AppBar(

        backgroundColor:
        Colors.white,

        elevation:
        0,

        title:const Text(

          "Mi perfil",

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



            const SizedBox(height:10),




            Container(

              width:100,

              height:100,


              decoration:BoxDecoration(

                gradient:
                const LinearGradient(

                  colors:[

                    AppColors.primary,

                    AppColors.primaryDark,

                  ],

                ),


                shape:
                BoxShape.circle,


                boxShadow:[

                  BoxShadow(

                    color:
                    AppColors.primary.withValues(alpha:0.25),

                    blurRadius:
                    20,

                    offset:
                    const Offset(0,10),

                  )

                ],

              ),



              child:const Icon(

                Icons.person_rounded,

                color:
                Colors.white,

                size:55,

              ),

            ),




            const SizedBox(height:18),




            Text(

              user.name,

              style:
              AppTextStyles.headlineMedium,

            ),




            const SizedBox(height:6),




            const Text(

              "Usuario MotoGo",

              style:TextStyle(

                color:
                Colors.grey,

                fontSize:14,

              ),

            ),




            const SizedBox(height:30),




            Container(

              width:
              double.infinity,


              padding:
              const EdgeInsets.all(22),



              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(26),

              ),



              child:Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceAround,


                children:[



                  _Stat(

                    value:
                    "${user.rating}",

                    title:
                    "Rating",

                  ),




                  _Stat(

                    value:
                    "${user.completedTrips}",

                    title:
                    "Viajes",

                  ),




                  const _Stat(

                    value:
                    "VIP",

                    title:
                    "Estado",

                  ),



                ],

              ),


            ),




            const SizedBox(height:25),





            _ProfileOption(

              icon:
              Icons.history_rounded,


              title:
              "Historial de viajes",



              subtitle:
              "Consulta tus viajes realizados",



              onTap:(){



                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>

                    const HistoryScreen(),

                  ),

                );


              },


            ),





            _ProfileOption(

              icon:
              Icons.favorite_rounded,


              title:
              "Motos favoritas",



              subtitle:
              "Conductores guardados",



              onTap:(){



                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>

                    const FavoritesScreen(),

                  ),

                );


              },


            ),





            _ProfileOption(

              icon:
              Icons.info_outline_rounded,


              title:
              "Sobre MotoGo",



              subtitle:
              "Conoce nuestra propuesta",



              onTap:(){



                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>

                    const AboutMotoGoScreen(),

                  ),

                );


              },


            ),



            const SizedBox(height:20),




            Container(

              padding:
              const EdgeInsets.all(18),


              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(20),

              ),



              child:const Row(

                children:[



                  Icon(

                    Icons.logout,

                    color:
                    Colors.red,

                  ),



                  SizedBox(width:15),




                  Text(

                    "Cerrar sesión",

                    style:TextStyle(

                      color:
                      Colors.red,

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





class _Stat extends StatelessWidget {


  final String value;

  final String title;



  const _Stat({

    required this.value,

    required this.title,

  });



  @override
  Widget build(BuildContext context){


    return Column(

      children:[



        Text(

          value,

          style:const TextStyle(

            fontSize:24,

            fontWeight:
            FontWeight.w800,

          ),

        ),



        const SizedBox(height:5),



        Text(

          title,

          style:const TextStyle(

            color:
            Colors.grey,

            fontSize:13,

          ),

        )


      ],

    );


  }


}





class _ProfileOption extends StatelessWidget {


  final IconData icon;

  final String title;

  final String subtitle;

  final VoidCallback onTap;



  const _ProfileOption({

    required this.icon,

    required this.title,

    required this.subtitle,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context){


    return GestureDetector(

      onTap:onTap,


      child:Container(

        margin:
        const EdgeInsets.only(bottom:14),


        padding:
        const EdgeInsets.all(18),



        decoration:BoxDecoration(

          color:
          Colors.white,

          borderRadius:
          BorderRadius.circular(22),


        ),



        child:Row(

          children:[



            Container(

              padding:
              const EdgeInsets.all(12),


              decoration:BoxDecoration(

                color:
                AppColors.primary.withValues(alpha:0.12),

                shape:
                BoxShape.circle,

              ),



              child:Icon(

                icon,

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

                    title,

                    style:const TextStyle(

                      fontSize:16,

                      fontWeight:
                      FontWeight.w700,

                    ),

                  ),




                  const SizedBox(height:3),




                  Text(

                    subtitle,

                    style:const TextStyle(

                      color:
                      Colors.grey,

                      fontSize:13,

                    ),

                  )



                ],

              ),

            ),




            const Icon(

              Icons.arrow_forward_ios,

              size:16,

              color:
              Colors.grey,

            )


          ],

        ),

      ),

    );


  }


}