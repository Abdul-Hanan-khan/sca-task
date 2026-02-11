import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:word_up/core/error/failures.dart';
import 'package:word_up/core/extensions/capitalize_all_first_letters.dart';
import 'package:word_up/core/network/firestore_service.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/utills/utilities.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';


abstract class ProfileServicesInterface {
  Future<Either<Failure, AppUser>> getProfileInformation({
    required String userId,
  });

  Future<Either<Failure, bool>> updateUserProfile({
    required String userId,
    required String email,
    required String fullName,
  });

  Future<Either<Failure, bool>> deleteAccountCompletely({
    required String currentPassword,
    required String userId,
  });
}

class ProfileService extends ProfileServicesInterface {
  final _firestore = FirestoreService.db;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<Either<Failure, bool>> updateUserProfile({
    required String userId,
    required String email,
    required String fullName,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;

      if (currentUser == null) {
        return left(Failure(AppStrings.unableToLoginNoUserDataFound));
      }
      await _firestore.collection('users').doc(userId).update({
        'fullName': fullName,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return right(true);
    } on FirebaseAuthException catch (e) {
      return left(Failure(Utilities.mapFirebaseError(e)));
    } catch (e) {
      return left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, AppUser>> getProfileInformation({
    required String userId,
  }) async {
    try {
      final querySnapshot = await _firestore
          .collection('users')
          .where("userId", isEqualTo: userId)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return left(
          Failure(AppStrings.couldNotGetTheLatestUserInfoAtTheMoment),
        );
      }
      final user = AppUser.fromJson(querySnapshot.docs.first.data());
      return right(user);
    } on FirebaseException catch (e) {
      print(e);
      return left(Failure(e.message.toString()));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteAccountCompletely({
    required String userId,
    required String currentPassword,
  }) async {
    try {
      User? user = _firebaseAuth.currentUser;
      if (user == null) return left(Failure(AppStrings.somethingWrong));
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(credential);
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .delete();
      await user.delete();

      return Right(true);
    } on FirebaseException catch (e) {
      print(e);
      return left(Failure(e.message.toString()));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }
}
