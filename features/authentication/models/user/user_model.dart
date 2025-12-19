//Model class representing user data
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:urban_bazar/utils/formatters/formatters.dart';

class UserModel {
  //make value final that not changed
  final String id;
  String firstName;
  String lastName;
  final String username;
  final String email;
  String phoneNumber;
  String profilePicture;


  ///constructor for user model


  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.profilePicture,

  });

  String get fullName => '$firstName $lastName';

  String get formattedPhoneNo =>
      UrbanBazarFormatters.formatPhoneNumber(phoneNumber);

  static List<String> nameParts(fullName) => fullName.split("");

  static String generateUsername(fullName) {
    List<String> nameParts = fullName.split(" ");
    String firstName = nameParts[0].toLowerCase();
    String lastName = nameParts.length > 1 ? nameParts[1].toLowerCase() : "";

    String camelCaseUsername = "$firstName$lastName";
    String usernameWithPrefix = "cwt_$camelCaseUsername";
    return usernameWithPrefix;
  }

  //Static function to make empty user model
  static UserModel empty() =>
      UserModel(id: '',
          firstName: '',
          lastName: '',
          username: '',
          email: '',
          phoneNumber: '',
          profilePicture: '');

  Map<String, dynamic> toJson() {
    return {
      'FirstName': firstName,
      'LastName': lastName,
      'Username': username,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'ProfilePicture': profilePicture,
    };
  }

  //factory method to create  a user model from a firebase document snapshot.
  // factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document){
  //   if (document.data() != null) {
  //     final data = document.data()!;
  //     return UserModel(id: document.id,
  //       firstName : data['FirstName']??'',
  //       lastName : data['LastName']??'',
  //       username : data['Username']??'',
  //       email : data['Email']??'',
  //       phoneNumber : data['PhoneNumber']??'',
  //       profilePicture : data['ProfilePicture']??'',
  //
  //     );
  //   }
  // }


  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return UserModel(
        id: document.id,
        firstName: data['FirstName'] ?? '',
        lastName: data['LastName'] ?? '',
        username: data['Username'] ?? '',
        email: data['Email'] ?? '',
        phoneNumber: data['PhoneNumber'] ?? '',
        profilePicture: data['ProfilePicture'] ?? '',
      );
    } else {
      throw Exception('Document data is null');
    }
  }


}