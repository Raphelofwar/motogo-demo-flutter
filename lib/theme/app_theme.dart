import 'package:flutter/material.dart';

import 'app_colors.dart';



class AppTheme {


  static ThemeData lightTheme = ThemeData(


    useMaterial3: true,


    scaffoldBackgroundColor:
    AppColors.background,



    colorScheme:
    ColorScheme.fromSeed(

      seedColor:
      AppColors.primary,

    ),



    appBarTheme:
    const AppBarTheme(

      backgroundColor:
      Colors.white,

      elevation:
      0,

      foregroundColor:
      AppColors.dark,

      centerTitle:
      false,

    ),



    inputDecorationTheme:
    InputDecorationTheme(


      filled:
      true,


      fillColor:
      Colors.white,


      border:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(18),

        borderSide:
        BorderSide.none,

      ),



      enabledBorder:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(18),

        borderSide:
        BorderSide.none,

      ),



      focusedBorder:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(18),

        borderSide:
        BorderSide(

          color:
          AppColors.primary,

          width:
          2,

        ),

      ),



    ),




    elevatedButtonTheme:
    ElevatedButtonThemeData(


      style:
      ElevatedButton.styleFrom(


        backgroundColor:
        AppColors.primary,


        foregroundColor:
        Colors.white,


        elevation:
        0,


        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(18),

        ),


      ),

    ),



  );


}