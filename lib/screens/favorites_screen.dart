import 'package:flutter/material.dart';

import '../data/drivers_data.dart';

import '../theme/app_colors.dart';

import '../widgets/driver_card.dart';

import 'driver_detail_screen.dart';



class FavoritesScreen extends StatelessWidget {


  const FavoritesScreen({super.key});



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

          "Motos favoritas",

          style:TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),

      ),



      body:ListView.builder(

        padding:
        const EdgeInsets.all(20),



        itemCount:
        drivers.length,



        itemBuilder:(context,index){


          final driver =
          drivers[index];



          return Padding(

            padding:
            const EdgeInsets.only(bottom:16),



            child:DriverCard(

              name:
              driver.name,


              bike:
              driver.bike,


              rating:
              driver.rating.toString(),



              price:
              driver.price,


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


        },

      ),

    );


  }


}