class Contacts {
  final int id ;
  final String email;
  final String fristname;
  final String lastname;
  final String avatar;

  Contacts ({
    required this.id,
    required this.email,
    required this.fristname,
    required this.lastname,
    required this.avatar,
  });

  String get fullName => '$fristname $lastname';

  factory Contacts.fromJson(Map< String, dynamic> json) {
    return Contacts(

      id: json ['id'] ?? 0,
      email: json ['email'] ?? '',
      fristname: json ['first_name'] ?? '',
      lastname: json ['last_name'] ?? '',
      avatar: json ['avatar'] ?? '',

    );
  }



}