// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserModel {
  String email;
  bool planActive;
  UserModel({
    required this.email,
    required this.planActive,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'planActive': planActive,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      email: map['email'] as String,
      planActive: map['planActive'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserRegister {
  String email;
  String password;
  UserRegister({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'password': password,
    };
  }

  factory UserRegister.fromMap(Map<String, dynamic> map) {
    return UserRegister(
      email: map['email'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserRegister.fromJson(String source) =>
      UserRegister.fromMap(json.decode(source) as Map<String, dynamic>);
}



