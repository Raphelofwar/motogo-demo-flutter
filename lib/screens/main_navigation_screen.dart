import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

import 'home_screen.dart';

import 'history_screen.dart';

import 'favorites_screen.dart';

import 'profile_screen.dart';



class MainNavigationScreen extends StatefulWidget {


  const MainNavigationScreen({

    super.key,

  });



  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();


}



class _MainNavigationScreenState
extends State<MainNavigationScreen>{



  int index = 0;



  final screens = const [


    HomeScreen(),

    HistoryScreen(),

    FavoritesScreen(),

    ProfileScreen(),

  ];



  @override
  Widget build(BuildContext context){


    return Scaffold(


      body:
      screens[index],



      bottomNavigationBar:
      NavigationBar(

        selectedIndex:
        index,


        onDestinationSelected:(value){


          setState((){

            index=value;

          });


        },


        indicatorColor:
        AppColors.primary.withValues(alpha:0.15),



        destinations:[



          NavigationDestination(

            icon:
            Icon(Icons.home_outlined),

            selectedIcon:
            Icon(

              Icons.home,

              color:
              AppColors.primary,

            ),

            label:
            "Inicio",

          ),




          NavigationDestination(

            icon:
            Icon(Icons.history),

            label:
            "Viajes",

          ),




          NavigationDestination(

            icon:
            Icon(Icons.favorite_outline),

            label:
            "Favoritos",

          ),




          NavigationDestination(

            icon:
            Icon(Icons.person_outline),

            label:
            "Perfil",

          ),



        ],

      ),


    );


  }


}