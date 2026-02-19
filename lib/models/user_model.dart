class UserModel {
  final String firstName;
  final String lastName;
  final String gender;
  final String mobile;
  final String email;
  final String country;
  final String username;
  final String password;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.mobile,
    required this.email,
    required this.country,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toMap() => {
    'firstName': firstName,
    'lastName': lastName,
    'gender': gender,
    'mobile': mobile,
    'email': email,
    'country': country,
    'username': username,
    'password': password,
  };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    firstName: map['firstName'] ?? '',
    lastName: map['lastName'] ?? '',
    gender: map['gender'] ?? 'Male',
    mobile: map['mobile'] ?? '',
    email: map['email'] ?? '',
    country: map['country'] ?? '',
    username: map['username'] ?? '',
    password: map['password'] ?? '',
  );
}
