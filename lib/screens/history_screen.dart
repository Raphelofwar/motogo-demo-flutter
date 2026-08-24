import 'package:flutter/material.dart';

import '../data/rides_data.dart';

import '../theme/app_colors.dart';

import '../widgets/trip_card.dart';

import 'trip_detail_screen.dart';



class HistoryScreen extends StatelessWidget {


  const HistoryScreen({super.key});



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

          "Historial de viajes",

          style:TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),

      ),



      body:rides.isEmpty

      ? const Center(

          child:Text(

            "Aún no tienes viajes",

          ),

        )


      :ListView.builder(

        padding:
        const EdgeInsets.all(20),


        itemCount:
        rides.length,



        itemBuilder:(context,index){



          final ride =
          rides[index];



          return Padding(

            padding:
            const EdgeInsets.only(bottom:16),



            child:TripCard(

              ride:
              ride,


              onTap:(){



                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>

                    TripDetailScreen(

                      ride:
                      ride,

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