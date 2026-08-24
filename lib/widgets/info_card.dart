import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class InfoCard extends StatelessWidget {


  final IconData icon;

  final String title;

  final String description;



  const InfoCard({

    super.key,

    required this.icon,

    required this.title,

    required this.description,

  });



  @override
  Widget build(BuildContext context){


    return Container(

      padding:
      const EdgeInsets.all(20),



      decoration:BoxDecoration(

        color:
        Colors.white,


        borderRadius:
        BorderRadius.circular(24),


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

                    fontWeight:
                    FontWeight.bold,

                    fontSize:16,

                  ),

                ),




                const SizedBox(height:5),




                Text(

                  description,

                  style:const TextStyle(

                    color:
                    Colors.grey,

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