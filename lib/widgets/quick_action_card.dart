import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class QuickActionCard extends StatelessWidget {


  final IconData icon;

  final String title;

  final VoidCallback onTap;



  const QuickActionCard({

    super.key,

    required this.icon,

    required this.title,

    required this.onTap,

  });



  @override
  Widget build(BuildContext context) {


    return GestureDetector(

      onTap:onTap,


      child:Container(

        padding:
        const EdgeInsets.all(18),


        decoration:BoxDecoration(

          color:Colors.white,

          borderRadius:
          BorderRadius.circular(20),

        ),



        child:Column(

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




            const SizedBox(height:10),




            Text(

              title,

              textAlign:
              TextAlign.center,

              style:const TextStyle(

                fontWeight:
                FontWeight.w600,

              ),

            )

          ],

        ),

      ),

    );

  }

}