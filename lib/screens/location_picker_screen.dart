import 'package:flutter/material.dart';


import '../theme/app_colors.dart';


import '../widgets/map_preview.dart';


import 'available_drivers_screen.dart';



class LocationPickerScreen extends StatefulWidget {


  const LocationPickerScreen({

    super.key,

  });



  @override
  State<LocationPickerScreen> createState() =>
      _LocationPickerScreenState();


}



class _LocationPickerScreenState
extends State<LocationPickerScreen>{



  final controller =
  TextEditingController();



  String current =
  "Mi ubicación";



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

          "Seleccionar destino",

        ),

      ),



      body:Padding(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          children:[



            Container(

              padding:
              const EdgeInsets.symmetric(

                horizontal:18,

              ),


              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(20),

              ),



              child:TextField(

                controller:
                controller,


                decoration:
                const InputDecoration(

                  hintText:
                  "¿A dónde quieres ir?",

                  border:
                  InputBorder.none,

                  icon:
                  Icon(

                    Icons.search,

                  ),

                ),

              ),

            ),





            const SizedBox(height:20),




            MapPreview(

              currentLocation:
              current,


              destination:
              controller.text.isEmpty

              ? "Destino"

              : controller.text,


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

                      const AvailableDriversScreen(),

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

                  "BUSCAR MOTO",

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