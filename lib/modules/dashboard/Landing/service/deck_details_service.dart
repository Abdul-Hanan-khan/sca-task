
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:word_up/core/error/failures.dart';
import 'package:word_up/core/network/firestore_service.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:dartz/dartz.dart';


abstract class DeckDetailsInterface {

  Future<Either<Failure, bool>> addToFavorite({required String userId,required String deckId});
  Future<Either<Failure, bool>> removeFavorite({required String userId,required String deckId});
  Future<Either<Failure, bool>> isFavorite({required String userId,required String deckId});
}

class DeckDetailsService extends DeckDetailsInterface {
  final _firestore = FirestoreService.db;

  @override
  Future<Either<Failure, bool>> isFavorite({
    required String userId,
    required String deckId,
  }) async {
    try {
      final favCollection = _firestore.collection('favourites');
      final querySnapshot = await favCollection
          .where('user_id', isEqualTo: userId)
          .where('deck_id', isEqualTo: deckId)
          .limit(1)
          .get();
      final isFav = querySnapshot.docs.isNotEmpty;
      return right(isFav);
    } on FirebaseException catch (e) {
      print(e);
      return left(Failure(e.message.toString()));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }


  @override
  Future<Either<Failure, bool>> addToFavorite({
    required String userId,
    required String deckId,
  }) async {
    try {
      final favCollection = _firestore.collection('favourites');
      final userRef = _firestore.collection('users').doc(userId);
      String docId = favCollection.doc().id;
      await favCollection.doc(docId).set({
        'id':docId,
        'user_id': userId,
        'deck_id': deckId,
        'created_at': FieldValue.serverTimestamp(),
      });
      await userRef.update({
        'favorite_count': FieldValue.increment(1),
      });
      return right(true);
    } on FirebaseException catch (e) {
      print(e);
      return left(Failure(e.message.toString()));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }

  @override
  Future<Either<Failure, bool>> removeFavorite({
    required String userId,
    required String deckId,
  }) async {
    try {
      final favCollection = _firestore.collection('favourites');
      final userRef = _firestore.collection('users').doc(userId);

      final querySnapshot = await favCollection
          .where('user_id', isEqualTo: userId)
          .where('deck_id', isEqualTo: deckId)
          .get();
      for (var doc in querySnapshot.docs) {
        await favCollection.doc(doc.id).delete();
      }
      await userRef.update({
        'favorite_count': FieldValue.increment(-1),
      });
      return right(true);
    } on FirebaseException catch (e) {
      print(e);
      return left(Failure(e.message.toString()));
    } catch (e) {
      print(e);
      return left(Failure(AppStrings.somethingWrong));
    }
  }
}
