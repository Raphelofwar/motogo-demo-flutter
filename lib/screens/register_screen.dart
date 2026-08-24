import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

import 'main_navigation_screen.dart';



class RegisterScreen extends StatelessWidget {


  const RegisterScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){



    return Scaffold(

      backgroundColor:
      AppColors.background,



      appBar:
      AppBar(

        title:
        const Text(

          "Crear cuenta",

        ),

      ),



      body:
      Padding(

        padding:
        const EdgeInsets.all(24),



        child:Column(

          children:[



            const SizedBox(height:20),




            TextField(

              decoration:
              InputDecoration(

                hintText:
                "Nombre completo",

                prefixIcon:
                const Icon(

                  Icons.person,

                ),

              ),

            ),




            const SizedBox(height:18),





            TextField(

              decoration:
              InputDecoration(

                hintText:
                "Correo electrónico",

                prefixIcon:
                const Icon(

                  Icons.email,

                ),

              ),

            ),




            const SizedBox(height:18),





            TextField(

              obscureText:true,

              decoration:
              InputDecoration(

                hintText:
                "Crear contraseña",

                prefixIcon:
                const Icon(

                  Icons.lock,

                ),

              ),

            ),




            const Spacer(),




            SizedBox(

              width:
              double.infinity,


              height:
              58,


              child:ElevatedButton(

                onPressed:(){



                  Navigator.pushAndRemoveUntil(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>

                      const MainNavigationScreen(),

                    ),

                    (route)=>false,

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

                  "CREAR CUENTA",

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