class UserModel {
  final String uid;
  final String email;
  final String firstName;
  final String lastName;
  final String role;
  final DateTime registrationDate;
  final String? dateOfBirth;

  UserModel({
    required this.uid,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.registrationDate,
    this.dateOfBirth,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      role: map['role'] ?? 'user',
      registrationDate: map['registrationDate']?.toDate() ?? DateTime.now(),
      dateOfBirth: map['dateOfBirth'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'role': role,
      'registrationDate': registrationDate,
      'dateOfBirth': dateOfBirth,
    };
  }

  String get displayName => '$firstName $lastName';
}
