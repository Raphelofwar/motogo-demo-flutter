import 'package:flutter/material.dart';

import '../models/driver.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/primary_button.dart';

import 'searching_driver_screen.dart';



class RideConfirmationScreen extends StatelessWidget {


  final Driver driver;



  const RideConfirmationScreen({

    super.key,

    required this.driver,

  });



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

          "Confirmar viaje",

          style:TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),

      ),



      body:Padding(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          children:[



            const SizedBox(height:20),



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

                Icons.motorcycle,

                size:50,

                color:
                AppColors.primary,

              ),

            ),




            const SizedBox(height:20),




            Text(

              driver.name,

              style:
              AppTextStyles.headlineMedium,

            ),




            Text(

              driver.bike,

              style:
              AppTextStyles.body,

            ),




            const SizedBox(height:30),




            Container(

              padding:
              const EdgeInsets.all(22),


              decoration:BoxDecoration(

                color:
                Colors.white,


                borderRadius:
                BorderRadius.circular(25),

              ),



              child:Column(

                children:[



                  _RowInfo(

                    title:"Ruta",

                    value:"Tu ubicación → Destino",

                  ),



                  _RowInfo(

                    title:"Tiempo",

                    value:driver.time,

                  ),



                  _RowInfo(

                    title:"Tarifa",

                    value:driver.price,

                  ),



                ],

              ),


            ),





            const Spacer(),




            PrimaryButton(

              text:"CONFIRMAR VIAJE",

              icon:Icons.check_circle,



              onPressed:(){



                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:(context)=>

                    const SearchingDriverScreen(),

                  ),

                );


              },

            )



          ],

        ),

      ),

    );


  }


}





class _RowInfo extends StatelessWidget {


  final String title;

  final String value;



  const _RowInfo({

    required this.title,

    required this.value,

  });



  @override
  Widget build(BuildContext context) {


    return Padding(

      padding:
      const EdgeInsets.only(bottom:18),


      child:Row(

        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,


        children:[



          Text(

            title,

            style:
            AppTextStyles.body,

          ),



          Text(

            value,

            style:const TextStyle(

              fontWeight:
              FontWeight.bold,

            ),

          )


        ],

      ),

    );


  }


}