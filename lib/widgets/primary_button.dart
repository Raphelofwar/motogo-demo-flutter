import 'package:flutter/material.dart';

import '../theme/app_colors.dart';


class PrimaryButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final IconData? icon;


  const PrimaryButton({

    super.key,

    required this.text,

    required this.onPressed,

    this.icon,

  });



  @override
  Widget build(BuildContext context) {


    return SizedBox(

      width: double.infinity,

      height:58,


      child: ElevatedButton(

        onPressed:onPressed,


        style:ElevatedButton.styleFrom(

          backgroundColor:AppColors.primary,

          foregroundColor:Colors.white,

          elevation:8,

          shadowColor:
          AppColors.primary.withValues(alpha:0.25),


          shape:RoundedRectangleBorder(

            borderRadius:
            BorderRadius.circular(20),

          ),

        ),



        child:Row(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children:[


            if(icon != null)...[

              Icon(icon),

              const SizedBox(width:10),

            ],



            Text(

              text,

              style:const TextStyle(

                fontSize:16,

                fontWeight:
                FontWeight.w700,

              ),

            )


          ],

        ),

      ),

    );

  }

}