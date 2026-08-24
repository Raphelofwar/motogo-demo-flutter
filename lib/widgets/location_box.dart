import 'package:flutter/material.dart';


class LocationBox extends StatelessWidget {

  const LocationBox({
    super.key,
  });


  @override
  Widget build(BuildContext context) {


    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withValues(alpha:0.05),

            blurRadius: 15,

          )

        ],

      ),


      child: const Row(

        children: [

          Icon(

            Icons.location_on,

            color: Colors.orange,

          ),


          SizedBox(width:15),


          Text(

            "Buscar destino",

            style: TextStyle(

              color: Colors.grey,

              fontSize:16,

            ),

          ),

        ],

      ),

    );

  }

}