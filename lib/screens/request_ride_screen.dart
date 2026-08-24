import 'package:flutter/material.dart';


import '../theme/app_colors.dart';


import 'location_picker_screen.dart';



class RequestRideScreen extends StatelessWidget {


  const RequestRideScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor:
      AppColors.background,



      appBar:AppBar(

        backgroundColor:
        Colors.white,

        title:
        const Text(

          "Solicitar viaje",

        ),

      ),



      body:Padding(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          children:[



            Container(

              width:
              double.infinity,


              padding:
              const EdgeInsets.all(25),



              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(25),

              ),



              child:Column(

                children:[



                  const Icon(

                    Icons.location_on,

                    size:60,

                    color:
                    AppColors.primary,

                  ),



                  const SizedBox(height:15),



                  const Text(

                    "¿A dónde quieres ir?",

                    style:TextStyle(

                      fontSize:22,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  )

                ],

              ),

            ),



            const Spacer(),




            SizedBox(

              width:
              double.infinity,

              height:58,


              child:ElevatedButton(

                onPressed:(){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>

                      const LocationPickerScreen(),

                    ),

                  );


                },


                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  AppColors.primary,

                  foregroundColor:
                  Colors.white,

                  shape:
                  RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(20),

                  ),

                ),



                child:
                const Text(

                  "CONTINUAR",

                  style:
                  TextStyle(

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),


              ),

            )


          ],

        ),

      ),


    );


  }


}