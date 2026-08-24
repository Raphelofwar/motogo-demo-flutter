import 'dart:async';

import 'package:flutter/material.dart';


import '../data/drivers_data.dart';

import '../theme/app_colors.dart';

import 'driver_found_screen.dart';



class SearchingDriverScreen extends StatefulWidget {


  const SearchingDriverScreen({

    super.key,

  });



  @override
  State<SearchingDriverScreen> createState() =>
      _SearchingDriverScreenState();

}



class _SearchingDriverScreenState 
extends State<SearchingDriverScreen> {



  @override
  void initState(){

    super.initState();

    _searchDriver();

  }





  Future<void> _searchDriver() async{


    await Future.delayed(

      const Duration(seconds:3),

    );


    if(!mounted)return;



    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder:(context)=>

        DriverFoundScreen(

          driver:
          drivers.first,

        ),

      ),

    );


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
      AppColors.background,



      body:Center(


        child:Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children:[



            Container(

              width:100,

              height:100,


              decoration:BoxDecoration(

                color:
                AppColors.primary.withValues(alpha:0.12),

                shape:
                BoxShape.circle,

              ),



              child:const Icon(

                Icons.search_rounded,

                size:50,

                color:
                AppColors.primary,

              ),

            ),




            const SizedBox(height:25),




            const Text(

              "Buscando conductor",

              style:TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),

            ),




            const SizedBox(height:10),




            const Text(

              "Estamos encontrando la mejor opción para ti",

              textAlign:
              TextAlign.center,

              style:TextStyle(

                color:
                Colors.grey,

                fontSize:15,

              ),

            ),




            const SizedBox(height:30),




            const CircularProgressIndicator(

              color:
              AppColors.primary,

            )


          ],

        ),


      ),


    );


  }


}