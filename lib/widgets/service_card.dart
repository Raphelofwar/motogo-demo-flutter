import 'package:flutter/material.dart';


class ServiceCard extends StatelessWidget {


  final IconData icon;
  final String title;
  final String subtitle;


  const ServiceCard({

    super.key,

    required this.icon,

    required this.title,

    required this.subtitle,

  });



  @override
  Widget build(BuildContext context) {


    return Container(

      width: 150,

      padding: const EdgeInsets.all(18),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withValues(alpha:0.05),

            blurRadius: 15,

          )

        ],

      ),


      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [


          Icon(

            icon,

            color: Colors.orange,

            size:30,

          ),


          const SizedBox(height:15),


          Text(

            title,

            style: const TextStyle(

              fontWeight: FontWeight.bold,

              fontSize:16,

            ),

          ),


          const SizedBox(height:5),


          Text(

            subtitle,

            style: const TextStyle(

              color: Colors.grey,

              fontSize:13,

            ),

          )


        ],

      ),

    );

  }

}