import 'package:flutter/material.dart';


import '../theme/app_colors.dart';


import '../widgets/info_card.dart';



class AboutMotoGoScreen extends StatelessWidget {


  const AboutMotoGoScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor:
      AppColors.background,



      appBar:
      AppBar(

        backgroundColor:
        Colors.white,

        title:
        const Text(

          "Sobre MotoGo",

        ),

      ),



      body:
      SingleChildScrollView(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            const Text(

              "MotoGo",

              style:TextStyle(

                fontSize:36,

                fontWeight:
                FontWeight.w900,

                color:
                AppColors.primary,

              ),

            ),




            const SizedBox(height:8),




            const Text(

              "La nueva forma de moverte por la ciudad.",

              style:TextStyle(

                fontSize:18,

                fontWeight:
                FontWeight.w600,

              ),

            ),




            const SizedBox(height:30),




            InfoCard(

              icon:
              Icons.speed,

              title:
              "Rápido",

              description:
              "Encuentra conductores cercanos en pocos segundos.",

            ),




            const SizedBox(height:15),




            InfoCard(

              icon:
              Icons.security,

              title:
              "Seguro",

              description:
              "Conductores verificados y experiencia confiable.",

            ),




            const SizedBox(height:15),




            InfoCard(

              icon:
              Icons.location_on,

              title:
              "Inteligente",

              description:
              "Rutas optimizadas y seguimiento del viaje.",

            ),




          ],

        ),

      ),

    );


  }


}