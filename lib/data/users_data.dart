class UserModel {


  final String name;

  final double rating;

  final int completedTrips;



  const UserModel({

    required this.name,

    required this.rating,

    required this.completedTrips,

  });


}





final UserModel currentUser =

const UserModel(


  name:
  "Usuario MotoGo",


  rating:
  5.0,


  completedTrips:
  12,


);