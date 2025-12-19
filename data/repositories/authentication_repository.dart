import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:urban_bazar/features/authentication/screens/login/login.dart';
import 'package:urban_bazar/features/authentication/screens/onboarding/onboarding.dart';
import 'package:urban_bazar/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:urban_bazar/features/shop/screens/navigation_menu.dart';

import 'exceptions/exceptions.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();
    ///Variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;


  ///Called from main.dart on app launch
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  screenRedirect () async{
    final user = _auth.currentUser;
    if(user!=null){
      if(user.emailVerified){
        Get.offAll(()=> const NavigationMenu());
      }else{
        Get.offAll(()=>VerifyEmailScreen(email: _auth.currentUser?.email,));
      }
    }else{
      //Local Storage

      if (kDebugMode){
        print('============ Get Storage Next Button ================');
        print(deviceStorage.read('IsFirstTime'));
      }

      deviceStorage.writeIfNull('IsFirstTime', true);
      deviceStorage.read('IsFirstTime') != true ? Get.offAll(()=> LoginScreen()) : Get.offAll(OnBoardingScreen());
    }

  }

  /*  ------------Email & Password Sign-in--------------*/
/// [Email Authentication] - Sign in
  Future<UserCredential> loginWithEmailAndPassword(String email, String password ) async {
    try{
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    }on FirebaseAuthException catch (e) {
      throw UrbanBazarFirebaseAuthException(e.code).message;
    }on FirebaseException catch (e) {
      throw UrbanBazarFirebaseAuthException(e.code).message;
    }on FormatException catch (_) {
      throw const UrbanBazarFormatException();
    }on PlatformException catch (e) {
      throw UrbanBazarPlatformException(e.code).message;
    }catch (e){
      throw 'Something went wrong. Please try again!';
    }

  }
/// [Email Authentication] - Register
 Future<UserCredential> registerWithEmailAndPassword(String email, String password ) async {
   try{
     return await _auth.createUserWithEmailAndPassword(email: email, password: password);
   }on FirebaseAuthException catch (e) {
     throw UrbanBazarFirebaseAuthException(e.code).message;
   }on FirebaseException catch (e) {
     throw UrbanBazarFirebaseAuthException(e.code).message;
   }on FormatException catch (_) {
     throw const UrbanBazarFormatException();
   }on PlatformException catch (e) {
     throw UrbanBazarPlatformException(e.code).message;
   }catch (e){
     throw 'Something went wrong. Please try again!';
   }

 }
/// [reAuthentication] - ReAuthentication user
/// [Email Authentication] - Mail Verification
Future<void>sendEmailVerification()async{
  try{
    await _auth.currentUser?.sendEmailVerification();
  }on FirebaseAuthException catch (e) {
    throw UrbanBazarFirebaseAuthException(e.code).message;
  }on FirebaseException catch (e) {
    throw UrbanBazarFirebaseAuthException(e.code).message;
  }on FormatException catch (_) {
    throw const UrbanBazarFormatException();
  }on PlatformException catch (e) {
    throw UrbanBazarPlatformException(e.code).message;
  }catch (e){
    throw 'Something went wrong. Please try again!';
  }
}
/// [Email Authentication] - Forget Password


/*---------Federated identity & social sign in-------------*/
///[googleAuthentication] -- Google Sign in
  Future<UserCredential?>signInWithGoogle()async{
    try{
      //Trigger the authentication flow
      final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();
//obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth = await userAccount?.authentication;

      //create new credential
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      //once signin return to the User credential
      return await _auth.signInWithCredential(credentials);


    }on FirebaseAuthException catch (e) {
      throw UrbanBazarFirebaseAuthException(e.code).message;
    }on FirebaseException catch (e) {
      throw UrbanBazarFirebaseAuthException(e.code).message;
    }on FormatException catch (_) {
      throw const UrbanBazarFormatException();
    }on PlatformException catch (e) {
      throw UrbanBazarPlatformException(e.code).message;
    }catch (e){
      if(kDebugMode) print( 'Something went wrong: $e ');
      return null;
    }
  }
///[facebookAuthentication] -- Facebook Sign in
/*--------- ./end Federated identity & social sign in-------------*/
///[LogoutUser] - Valid for any authentication
Future<void>logout()async{
  try{
    await FirebaseAuth.instance.signOut();
    Get.offAll(()=> const LoginScreen());
  }on FirebaseAuthException catch (e) {
    throw UrbanBazarFirebaseAuthException(e.code).message;
  }on FirebaseException catch (e) {
    throw UrbanBazarFirebaseAuthException(e.code).message;
  }on FormatException catch (_) {
    throw const UrbanBazarFormatException();
  }on PlatformException catch (e) {
    throw UrbanBazarPlatformException(e.code).message;
  }catch (e){
    throw 'Something went wrong. Please try again!';
  }
}
/// Delete user  - Remove user authentication and fireStore account
}