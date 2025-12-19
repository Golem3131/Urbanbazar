import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:urban_bazar/data/repositories/authentication_repository.dart';
import 'package:urban_bazar/features/personalization/controllers/user/user_controller.dart';

import '../../../../common/widgets/loader/urban_bazar_loaders.dart';
import '../../../../common/widgets/network/network_manager.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/popups/full_screen_loader.dart';

class LoginController extends GetxController{
  //Variables
  final localStorage = GetStorage();
  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());


  @override
  void onInit() {
    email.text= localStorage.read('REMEMBER_ME_EMAIL')??'';
    password.text= localStorage.read('REMEMBER_ME_PASSWORD')??'';
    super.onInit();
  }

  ///Email and password login
  Future<void> emailAndPasswordSignIn() async {
    try {
      // Start Loading
      UrbanBazarFullScreenLoader.openLoadingDialog(
          'Logging you in....',
          UrbanBazarImages.decorAnimation);
      // Check Internet Connectivity

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected){
        // return;
        // {


        UrbanBazarFullScreenLoader.stopLoading();
        return;
      }
      // Form Validation
      if (!loginFormKey.currentState!.validate()){
        // return;
        // {
        UrbanBazarFullScreenLoader.stopLoading();
        return;
      }
      // Save data if Remember Me is selected
      if(rememberMe.value){
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      //Login user using Email & password Authentication
      final userCredentials = await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      // Remove  Loader
      UrbanBazarFullScreenLoader.stopLoading();
      // reDirected
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Remove  Loader
      UrbanBazarFullScreenLoader.stopLoading();
      // Show some Generic Error to the user
      UrbanBazarLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  ///Google SignIn Authentication
  Future<void> googleSignIn() async{
    try{

      //Start Loader
      UrbanBazarFullScreenLoader.openLoadingDialog('Logging you in....', UrbanBazarImages.decorAnimation);

      //Check connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected){
        UrbanBazarFullScreenLoader.stopLoading();
        return;
      }

      //Google Authentication
      final userCredentials = await AuthenticationRepository.instance.signInWithGoogle();

      //save user record
      await userController.saveUserRecord(userCredentials);

      //remove Loader
      UrbanBazarFullScreenLoader.stopLoading();

      //redirect
      AuthenticationRepository.instance.screenRedirect();

    }catch(e){
      //remove Loader
      UrbanBazarFullScreenLoader.stopLoading();
      UrbanBazarLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }
}
