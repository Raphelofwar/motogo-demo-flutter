import 'package:flutter/material.dart';

import '../theme/app_colors.dart';



class ActiveMap extends StatelessWidget {


  final String driverName;



  const ActiveMap({

    super.key,

    required this.driverName,

  });



  @override
  Widget build(BuildContext context){


    return Container(

      height:280,

      width:double.infinity,


      decoration:BoxDecoration(

        color:
        const Color(0xffE8ECEF),

        borderRadius:
        BorderRadius.circular(28),

      ),



      child:Stack(

        children:[



          CustomPaint(

            size:
            Size.infinite,

            painter:
            _ActiveRoutePainter(),

          ),




          Positioned(

            top:70,

            left:55,

            child:_Point(

              color:
              Colors.green,

              icon:
              Icons.person_pin_circle,

              text:
              "Tú",

            ),

          ),




          Positioned(

            bottom:70,

            right:55,

            child:_Point(

              color:
              Colors.red,

              icon:
              Icons.location_on,

              text:
              "Destino",

            ),

          ),




          Positioned(

            top:125,

            left:170,

            child:Column(

              children:[



                Container(

                  width:55,

                  height:55,


                  decoration:BoxDecoration(

                    color:
                    AppColors.primary,

                    shape:
                    BoxShape.circle,

                    boxShadow:[

                      BoxShadow(

                        color:
                        AppColors.primary.withValues(alpha:0.35),

                        blurRadius:15,

                      )

                    ]

                  ),



                  child:const Icon(

                    Icons.motorcycle,

                    color:
                    Colors.white,

                  ),

                ),



                const SizedBox(height:5),




                Container(

                  padding:
                  const EdgeInsets.symmetric(

                    horizontal:8,

                    vertical:4,

                  ),



                  decoration:BoxDecoration(

                    color:
                    Colors.white,

                    borderRadius:
                    BorderRadius.circular(10),

                  ),



                  child:Text(

                    driverName,

                    style:const TextStyle(

                      fontSize:11,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),

                )


              ],

            ),

          ),



        ],

      ),

    );


  }


}



class _Point extends StatelessWidget {


  final Color color;

  final IconData icon;

  final String text;



  const _Point({

    required this.color,

    required this.icon,

    required this.text,

  });



  @override
  Widget build(BuildContext context){


    return Column(

      children:[



        Icon(

          icon,

          color:
          color,

          size:38,

        ),



        Text(

          text,

          style:const TextStyle(

            fontSize:12,

            fontWeight:
            FontWeight.bold,

          ),

        )

      ],

    );


  }


}




class _ActiveRoutePainter extends CustomPainter {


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

      120,

    );



    path.cubicTo(

      150,

      40,

      220,

      230,

      320,

      140,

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