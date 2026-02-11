import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:word_up/core/error/failures.dart';
import 'package:word_up/core/network/firestore_service.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/utills/enums.dart';
import 'package:word_up/core/utills/utilities.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthInterface {
  Future<Either<Failure, AppUser>> performSignup({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, AppUser>> performLogin({
    required String email,
    required String password,
  });  Future<Either<Failure, bool>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<Either<Failure, AppUser>> getUser({
    required String userId,
  });

    Future<Either<Failure, bool>> sendResetPasswordEmail({
    required String email,
  });

  Future<Either<Failure, AppUser>> signInWithGoogle();


}

class AuthService extends AuthInterface {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _firestore = FirestoreService.db;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  @override
  Future<Either<Failure, AppUser>> performSignup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password:password,
      );

      final user = userCredential.user;

      if (user != null) {
        await user.sendEmailVerification();
        final docRef = _firestore.collection('users').doc(user.uid);
        await docRef.set({
          'userId': user.uid,
          'fullName': fullName,
          'email': email,
          'createdAt':DateTime.now().toString(),
          'createdAtTimestamp': DateTime.now().millisecondsSinceEpoch,
          'status':UserStatusEnum.active.name,
          'userType': UserType.customer.name,
          "profileImageUrl":''
        });

        return right(AppUser(
            email: RxString(email),
            fullName: RxString(fullName),
            id: user.uid,
            profileImageURL: '',
            status: UserStatusEnum.active.name
        ),
        );
      }else{
        return left(Failure(AppStrings.somethingWrong));
      }
    } on FirebaseAuthException catch (e) {
      print(e);
      return Left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      print(e);
      return Left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, AppUser>> performLogin({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;
      if (user != null) {
        // if(!user.emailVerified){
        //   try {
        //    await user.sendEmailVerification();
        //   } on Exception catch (e) {
        //     print(e);
        //   }
        //   return left(Failure(AppStrings.emailNotVerifiedWeHaveSentLink));
        // }
        bool emailVerified = false;
        await isEmailVerified().then((status){
          emailVerified = status;
        });
        if(!emailVerified){
          await user.sendEmailVerification();
          return left(Failure(AppStrings.emailNotVerifiedWeHaveSentLink));
        }
        final querySnapshot = await _firestore.collection('users').where('userId',isEqualTo: user.uid).get();

        if (querySnapshot.docs.isNotEmpty) {
          final userData = querySnapshot.docs.first.data();
          final authModel = AppUser.fromJson(userData);
          return right(authModel);
        } else {
          return left(Failure(AppStrings.unableToLoginNoUserDataFound));
        }
      } else {
        return left(Failure(AppStrings.somethingWrong));
      }
    } on FirebaseAuthException catch (e) {
      print(e);
      return left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, AppUser>> getUser({required String userId}) async {
    try {

        final querySnapshot = await _firestore.collection('users').where('userId',isEqualTo: userId).get();

        if (querySnapshot.docs.isNotEmpty) {
          final userData = querySnapshot.docs.first.data();
          final authModel = AppUser.fromJson(userData);
          return right(authModel);
        } else {
          return left(Failure(AppStrings.unableToLoginNoUserDataFound));
        }

    } on FirebaseAuthException catch (e) {
      print(e);
      return left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, bool>> sendResetPasswordEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return right(true);
    } on FirebaseAuthException catch (e) {
      print(e);
      return Left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      print(e);
      return Left(Failure(AppStrings.somethingWrong));
    }
  }
  @override
  Future<Either<Failure, AppUser>> signInWithGoogle() async {
    try {
      // 1. Trigger Google Sign-In
      if(Platform.isAndroid){
        await _googleSignIn.initialize(serverClientId: "394874053700-aglb56fs7tdf2tsek1tj0mgdqcc8gdnr.apps.googleusercontent.com");
      }

      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate(scopeHint: ['email','profile']);

      if (googleUser == null) {
        return left(Failure(AppStrings.somethingWrong));
      }

      // 2. Get auth details (NEW API)
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // 3. Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        // accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 4. Sign in to Firebase
      final UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      final user = userCredential.user;

      if (user == null) {
        return left(Failure(AppStrings.somethingWrong));
      }

      // 5. Sync user with Firestore
      final userDoc =
      _firestore.collection('users').doc(user.uid);

      final snapshot = await userDoc.get();

      if (!snapshot.exists) {
        // New user → create Firestore document
        await userDoc.set({
          'userId': user.uid,
          'fullName': user.displayName ?? '',
          'email': user.email ?? '',
          'createdAt': DateTime.now().toString(),
          'createdAtTimestamp':
          DateTime.now().millisecondsSinceEpoch,
          'status': UserStatusEnum.active.name,
          'profileImageUrl': user.photoURL ?? '',
          'userType':'free',
        });
      }

      // 6. Return AppUser (from Firestore)
      final freshSnapshot = await userDoc.get();
      final authModel =
      AppUser.fromJson(freshSnapshot.data()!);

      return right(authModel);
    } on FirebaseAuthException catch (e) {
      print(e.message);
      return left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }

 


  Future<bool> isEmailVerified() async {
    User? user = _auth.currentUser;

    if (user == null) return false;

    await user.reload();
    user = _auth.currentUser;

    return user?.emailVerified ?? false;
  }

  @override
  Future<Either<Failure, bool>> changePassword({required String currentPassword, required String newPassword}) async {
    try {
      User? user = _auth.currentUser;

      if (user == null) {
        throw Exception("No logged-in user");
      }

      // 🔑 Step 1: Reauthenticate
      AuthCredential credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );

      await user.reauthenticateWithCredential(credential);

      // 🔐 Step 2: Update password
      await user.updatePassword(newPassword);
      await _auth.signOut();
      return right(true);

    } on FirebaseAuthException catch (e) {
      return left(Failure(e.message.toString()));
    }
  }

}
