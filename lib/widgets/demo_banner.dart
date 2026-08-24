import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class DemoBanner extends StatelessWidget {


  const DemoBanner({

    super.key,

  });



  @override
  Widget build(BuildContext context){


    return Container(

      width:
      double.infinity,


      padding:
      const EdgeInsets.all(18),



      decoration:BoxDecoration(

        gradient:
        const LinearGradient(

          colors:[

            AppColors.primary,

            AppColors.primaryDark,

          ],

        ),



        borderRadius:
        BorderRadius.circular(22),


      ),



      child:Row(

        children:[



          Container(

            padding:
            const EdgeInsets.all(10),


            decoration:const BoxDecoration(

              color:
              Colors.white24,

              shape:
              BoxShape.circle,

            ),



            child:const Icon(

              Icons.rocket_launch,

              color:
              Colors.white,

            ),

          ),




          const SizedBox(width:14),




          const Expanded(

            child:Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children:[



                Text(

                  "MotoGo Demo",

                  style:TextStyle(

                    color:
                    Colors.white,

                    fontSize:17,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),




                SizedBox(height:4),




                Text(

                  "Experiencia de movilidad inteligente",

                  style:TextStyle(

                    color:
                    Colors.white70,

                    fontSize:13,

                  ),

                )



              ],

            ),

          )


        ],

      ),

    );


  }


}