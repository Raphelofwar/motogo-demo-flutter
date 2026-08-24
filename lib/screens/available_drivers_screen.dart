import 'package:flutter/material.dart';

import '../data/drivers_data.dart';

import '../theme/app_colors.dart';

import '../widgets/driver_card.dart';

import 'driver_detail_screen.dart';



class AvailableDriversScreen extends StatelessWidget {


  const AvailableDriversScreen({super.key});



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
      AppColors.background,



      appBar:AppBar(

        backgroundColor:
        Colors.white,

        foregroundColor:
        Colors.black,

        elevation:0,


        title:const Text(

          "Conductores disponibles",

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


              price:
              driver.price,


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


        },

      ),


    );


  }


}