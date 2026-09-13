class Redacteur {
  int? id;
  String nom;
  String prenom;
  String email;

  //Constructeur avec id
  Redacteur({this.id, required this.nom,required this.prenom,required this.email});

  //Constructeur sans id
  Redacteur.sansId({required this.nom,required this.prenom,required this.email}); 

//méthode toMap() pour transformer un objet Redacteur en Map<String, dynamic> pour SQLite
  Map<String, dynamic> toMap(){
    Map<String, dynamic> map = {
      'nom' : nom,
      'prenom' : prenom,
      'email' : email,
    };
    if (id != null){
      map['id'] = id;
    }
    return map;
  }
    //méthode pour reconstruire un objet Redacteur depuis un Map (depuis SALite)
    factory Redacteur.fromMap(Map<String, dynamic> map) {
      return Redacteur(
        id: map['id'],
        nom: map['nom'],
        prenom: map['prenom'],
        email: map['email'],
      );
    } 
  }