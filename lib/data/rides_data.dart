import '../models/ride.dart';



final List<Ride> rides = [


  const Ride(

    driverName:
    "Carlos Mendoza",


    motorcycle:
    "Empire Keeway RK",


    origin:
    "Centro",


    destination:
    "Terminal",


    date:
    "24 Agosto 2026",


    price:
    "Bs 3.50",


    rating:
    5.0,


  ),


];





void addRide(Ride ride){


  rides.insert(

    0,

    ride,

  );


}