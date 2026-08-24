import 'package:flutter/material.dart';


import '../theme/app_colors.dart';


import 'register_screen.dart';

import 'main_navigation_screen.dart';



class LoginScreen extends StatelessWidget {


  const LoginScreen({

    super.key,

  });



  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor:
      AppColors.background,



      body:
      SafeArea(

        child:
        Padding(

          padding:
          const EdgeInsets.all(24),



          child:
          Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,


            children:[



              const Spacer(),




              Container(

                width:80,

                height:80,


                decoration:
                const BoxDecoration(

                  color:
                  AppColors.primary,

                  shape:
                  BoxShape.circle,

                ),



                child:
                const Icon(

                  Icons.motorcycle_rounded,

                  color:
                  Colors.white,

                  size:45,

                ),

              ),




              const SizedBox(height:30),




              const Text(

                "Bienvenido a MotoGo",

                style:
                TextStyle(

                  fontSize:32,

                  fontWeight:
                  FontWeight.w900,

                ),

              ),




              const SizedBox(height:10),




              const Text(

                "Movilidad rápida, segura y diferente.",

                style:
                TextStyle(

                  color:
                  Colors.grey,

                  fontSize:16,

                ),

              ),




              const SizedBox(height:40),




              TextField(

                decoration:
                const InputDecoration(

                  hintText:
                  "Correo electrónico",

                  prefixIcon:
                  Icon(Icons.email),

                ),

              ),




              const SizedBox(height:15),




              TextField(

                obscureText:true,


                decoration:
                const InputDecoration(

                  hintText:
                  "Contraseña",

                  prefixIcon:
                  Icon(Icons.lock),

                ),

              ),




              const SizedBox(height:25),




              SizedBox(

                width:
                double.infinity,

                height:
                58,


                child:
                ElevatedButton(

                  onPressed:(){



                    Navigator.pushReplacement(

                      context,

                      MaterialPageRoute(

                        builder:(context)=>

                        const MainNavigationScreen(),

                      ),

                    );


                  },


                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    AppColors.primary,

                    foregroundColor:
                    Colors.white,

                  ),



                  child:
                  const Text(

                    "INGRESAR",

                    style:
                    TextStyle(

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),

                ),

              ),




              Center(

                child:
                TextButton(

                  onPressed:(){



                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(context)=>

                        const RegisterScreen(),

                      ),

                    );


                  },

                  child:
                  const Text(

                    "Crear cuenta",

                    style:
                    TextStyle(

                      color:
                      AppColors.primary,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),

                ),

              ),



              const Spacer(),




              const Center(

                child:
                Text(

                  "MotoGo Demo v1.0",

                  style:
                  TextStyle(

                    color:
                    Colors.grey,

                    fontSize:12,

                  ),

                ),

              )



            ],

          ),

        ),

      ),

    );


  }


}