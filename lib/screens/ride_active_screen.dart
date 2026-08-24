import 'package:flutter/material.dart';

import '../models/driver.dart';

import '../theme/app_colors.dart';

import '../widgets/active_map.dart';

import '../widgets/primary_button.dart';

import 'ride_completed_screen.dart';



class RideActiveScreen extends StatefulWidget {


  final Driver driver;



  const RideActiveScreen({

    super.key,

    required this.driver,

  });



  @override
  State<RideActiveScreen> createState() =>
      _RideActiveScreenState();


}



class _RideActiveScreenState
extends State<RideActiveScreen>{



  String status =
  "Conductor en camino";



  double distance =
  2.4;



  int minutes =
  6;



  void arrive(){



    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder:(context)=>

        RideCompletedScreen(

          driver:
          widget.driver,

        ),

      ),

    );


  }



  void cancel(){



    setState((){


      status =
      "Viaje cancelado";


    });



    Navigator.pop(context);


  }





  @override
  Widget build(BuildContext context){


    return Scaffold(


      backgroundColor:
      AppColors.background,



      body:SafeArea(

        child:SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),



          child:Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,


            children:[



              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,


                children:[



                  const Text(

                    "Viaje activo",

                    style:TextStyle(

                      fontSize:28,

                      fontWeight:
                      FontWeight.w800,

                    ),

                  ),




                  Container(

                    padding:
                    const EdgeInsets.symmetric(

                      horizontal:14,

                      vertical:8,

                    ),



                    decoration:BoxDecoration(

                      color:
                      Colors.green.withValues(alpha:0.12),

                      borderRadius:
                      BorderRadius.circular(20),

                    ),



                    child:Text(

                      status,

                      style:const TextStyle(

                        color:
                        Colors.green,

                        fontSize:12,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                  )



                ],

              ),





              const SizedBox(height:25),





              ActiveMap(

                driverName:
                widget.driver.name,

              ),




              const SizedBox(height:25),





              Container(

                padding:
                const EdgeInsets.all(22),


                decoration:BoxDecoration(

                  color:
                  Colors.white,

                  borderRadius:
                  BorderRadius.circular(26),

                ),



                child:Column(

                  children:[



                    Row(

                      children:[



                        CircleAvatar(

                          radius:30,

                          backgroundColor:
                          AppColors.primary.withValues(alpha:0.15),



                          child:const Icon(

                            Icons.motorcycle,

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

                                widget.driver.name,

                                style:const TextStyle(

                                  fontSize:18,

                                  fontWeight:
                                  FontWeight.bold,

                                ),

                              ),




                              Text(

                                widget.driver.bike,

                                style:const TextStyle(

                                  color:
                                  Colors.grey,

                                ),

                              )


                            ],

                          ),

                        )



                      ],

                    ),





                    const SizedBox(height:20),




                    const Divider(),




                    _Data(

                      icon:
                      Icons.route,

                      title:
                      "Distancia",

                      value:
                      "$distance km",

                    ),




                    _Data(

                      icon:
                      Icons.timer,

                      title:
                      "Llegada",

                      value:
                      "$minutes minutos",

                    ),




                    _Data(

                      icon:
                      Icons.payments,

                      title:
                      "Costo",

                      value:
                      widget.driver.price,

                    ),


                  ],

                ),

              ),





              const SizedBox(height:25),





              PrimaryButton(

                text:
                "LLEGUÉ A DESTINO",

                icon:
                Icons.flag,


                onPressed:
                arrive,

              ),




              const SizedBox(height:12),




              Center(

                child:TextButton(

                  onPressed:
                  cancel,


                  child:const Text(

                    "Cancelar viaje",

                    style:TextStyle(

                      color:
                      Colors.red,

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




class _Data extends StatelessWidget {


  final IconData icon;

  final String title;

  final String value;



  const _Data({

    required this.icon,

    required this.title,

    required this.value,

  });



  @override
  Widget build(BuildContext context){


    return Padding(

      padding:
      const EdgeInsets.symmetric(vertical:8),


      child:Row(

        children:[



          Icon(

            icon,

            color:
            AppColors.primary,

          ),



          const SizedBox(width:12),



          Expanded(

            child:Text(title),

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