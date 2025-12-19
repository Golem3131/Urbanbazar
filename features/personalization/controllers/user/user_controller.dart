import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:urban_bazar/common/widgets/loader/urban_bazar_loaders.dart';
import 'package:urban_bazar/data/repositories/user/user_repository.dart';
import 'package:urban_bazar/features/authentication/models/user/user_model.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final userRepository = Get.put(UserRepository());

  ///Save user Record from any registration provider
  Future<void> saveUserRecord(UserCredential? userCredentials) async {
    try {
      if (userCredentials != null) {
        //Convert name to first and last name
        final nameParts =
            UserModel.nameParts(userCredentials.user!.displayName ?? '');
        final username =
            UserModel.generateUsername(userCredentials.user!.displayName ?? '');

        //Map data
        final user = UserModel(
          id: userCredentials.user!.uid,
          firstName: nameParts[0],
          lastName: nameParts.length > 1 ? nameParts.sublist(1).join(' '):'',
          username: username,
          email: userCredentials.user!.email ?? '',
          phoneNumber: userCredentials.user!.phoneNumber ?? '',
          profilePicture: userCredentials.user!.photoURL ?? '',
        );


        //Save user data
        await userRepository.saveUserRecord(user);
      }
    } catch (e) {
      UrbanBazarLoaders.warningSnackBar(
          title: 'Data Not Saved',
          message:
              'Something went wrong while saving your data. You can resave your data in your profile.');
    }
  }
}
