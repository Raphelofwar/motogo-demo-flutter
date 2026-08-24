import 'package:flutter/material.dart';


import '../models/driver.dart';

import '../models/rating.dart';


import '../data/ratings_data.dart';


import '../theme/app_colors.dart';


import 'main_navigation_screen.dart';



class RatingScreen extends StatefulWidget {


  final Driver driver;



  const RatingScreen({

    super.key,

    required this.driver,

  });



  @override
  State<RatingScreen> createState() =>
      _RatingScreenState();


}



class _RatingScreenState 
extends State<RatingScreen>{



  double rating = 5;


  final comment =
  TextEditingController();



  void save(){



    ratings.add(

      Rating(

        driverName:
        widget.driver.name,

        score:
        rating,

        comment:
        comment.text.isEmpty

        ? "Excelente servicio"

        : comment.text,


        date:
        DateTime.now(),

      ),

    );



    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder:(context)=>

        const MainNavigationScreen(),

      ),

      (route)=>false,

    );


  }





  @override
  Widget build(BuildContext context){



    return Scaffold(

      backgroundColor:
      AppColors.background,



      body:SafeArea(

        child:Padding(

          padding:
          const EdgeInsets.all(24),



          child:Column(

            children:[



              const Spacer(),




              Container(

                width:110,

                height:110,


                decoration:BoxDecoration(

                  color:
                  Colors.amber.withValues(alpha:0.15),

                  shape:
                  BoxShape.circle,

                ),



                child:const Icon(

                  Icons.star,

                  color:
                  Colors.amber,

                  size:70,

                ),

              ),




              const SizedBox(height:25),




              const Text(

                "Califica tu viaje",

                style:TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),




              const SizedBox(height:15),




              Text(

                widget.driver.name,

                style:const TextStyle(

                  fontSize:18,

                ),

              ),




              const SizedBox(height:30),




              Row(

                mainAxisAlignment:
                MainAxisAlignment.center,


                children:List.generate(

                  5,

                  (index){



                    final active =
                    index < rating;



                    return IconButton(

                      onPressed:(){


                        setState((){

                          rating =
                          index + 1.0;


                        });


                      },


                      icon:Icon(

                        Icons.star,

                        size:42,

                        color:active

                        ? Colors.amber

                        : Colors.grey.shade300,

                      ),

                    );


                  },

                ),

              ),




              const SizedBox(height:20),




              TextField(

                controller:
                comment,


                maxLines:
                3,


                decoration:
                InputDecoration(

                  hintText:
                  "Comentario del viaje",

                  filled:true,

                  fillColor:
                  Colors.white,

                  border:
                  OutlineInputBorder(

                    borderRadius:
                    BorderRadius.circular(20),

                    borderSide:
                    BorderSide.none,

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

                  onPressed:
                  save,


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



                  child:const Text(

                    "GUARDAR CALIFICACIÓN",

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

      ),

    );


  }


}