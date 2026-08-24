import 'package:flutter/material.dart';


import '../theme/app_colors.dart';



class MapPreview extends StatelessWidget {


  final String currentLocation;

  final String destination;



  const MapPreview({

    super.key,

    required this.currentLocation,

    required this.destination,

  });



  @override
  Widget build(BuildContext context){



    return Container(

      height:260,

      width:double.infinity,



      decoration:BoxDecoration(

        color:
        const Color(0xffE9ECEF),


        borderRadius:
        BorderRadius.circular(28),



      ),



      child:Stack(

        children:[



          // SIMULACION MAPA


          Positioned.fill(

            child:CustomPaint(

              painter:
              _RoutePainter(),

            ),

          ),





          Positioned(

            top:55,

            left:40,

            child:_LocationMarker(

              color:
              Colors.green,

              title:
              currentLocation,

              icon:
              Icons.my_location,

            ),

          ),





          Positioned(

            bottom:55,

            right:45,

            child:_LocationMarker(

              color:
              Colors.red,

              title:
              destination,

              icon:
              Icons.location_on,

            ),

          ),




          Positioned(

            bottom:15,

            left:15,

            child:Container(

              padding:
              const EdgeInsets.symmetric(

                horizontal:15,

                vertical:10,

              ),



              decoration:BoxDecoration(

                color:
                Colors.white,

                borderRadius:
                BorderRadius.circular(20),

              ),



              child:const Row(

                children:[



                  Icon(

                    Icons.route,

                    color:
                    AppColors.primary,

                    size:18,

                  ),



                  SizedBox(width:8),



                  Text(

                    "3.5 km  •  8 min",

                    style:TextStyle(

                      fontWeight:
                      FontWeight.bold,

                    ),

                  )



                ],

              ),

            ),

          )



        ],

      ),

    );


  }


}





class _LocationMarker extends StatelessWidget {


  final Color color;

  final String title;

  final IconData icon;



  const _LocationMarker({

    required this.color,

    required this.title,

    required this.icon,

  });



  @override
  Widget build(BuildContext context){


    return Column(

      children:[



        Container(

          padding:
          const EdgeInsets.all(10),


          decoration:BoxDecoration(

            color:
            color,

            shape:
            BoxShape.circle,

            boxShadow:[

              BoxShadow(

                color:
                Colors.black.withValues(alpha:0.15),

                blurRadius:10,

              )

            ]

          ),



          child:Icon(

            icon,

            color:
            Colors.white,

            size:22,

          ),

        ),




        const SizedBox(height:5),




        Container(

          padding:
          const EdgeInsets.symmetric(

            horizontal:10,

            vertical:5,

          ),



          decoration:BoxDecoration(

            color:
            Colors.white,

            borderRadius:
            BorderRadius.circular(10),

          ),



          child:Text(

            title,

            style:const TextStyle(

              fontSize:11,

              fontWeight:
              FontWeight.bold,

            ),

          ),

        )


      ],

    );


  }


}




class _RoutePainter extends CustomPainter {


  @override
  void paint(Canvas canvas,Size size){


    final paint =
    Paint()

      ..color =
      AppColors.primary

      ..strokeWidth = 5

      ..style =
      PaintingStyle.stroke;



    final path =
    Path();



    path.moveTo(

      80,

      95,

    );



    path.cubicTo(

      150,

      20,

      220,

      230,

      300,

      150,

    );



    canvas.drawPath(

      path,

      paint,

    );


  }



  @override

  bool shouldRepaint(
      CustomPainter oldDelegate
  ){

    return false;

  }


}