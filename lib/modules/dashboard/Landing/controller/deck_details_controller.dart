import 'package:get/get.dart';
import 'package:word_up/core/local_services/message_service.dart';
import 'package:word_up/modules/dashboard/Landing/service/deck_details_service.dart';

class DeckDetailsController extends GetxController {
  DeckDetailsInterface service;

  DeckDetailsController({required this.service});


  RxBool processing = false.obs;
  RxBool loadingDeckDetails = false.obs;
  RxBool isFavouriteAlready = false.obs;

  Future<bool> checkIsDeckFavourite({
    required String userId,
    required String deckId,
  }) async {
    bool returnValue = false;
    loadingDeckDetails(true);
    var results = await service.isFavorite(userId: userId, deckId: deckId);
    results.fold(
      (failure) {
        returnValue = false;
        isFavouriteAlready(false);
        loadingDeckDetails(false);
      },
      (right) {
        if (right) {
          returnValue = true;
          isFavouriteAlready(true);
        } else {
          returnValue = false;
          isFavouriteAlready(false);
        }
        loadingDeckDetails(false);
      },
    );
    return returnValue;
  }

  Future<bool> addToFavourite({
    required String userId,
    required String deckId,
  }) async {
    bool returnValue = false;
    processing(true);
    var results = await service.addToFavorite(userId: userId, deckId: deckId);
    results.fold(
      (failure) {
        MessageService.showSnackBar(message: failure.message);
        returnValue = false;
        processing(false);
      },
      (right) {
        returnValue = true;
        processing(false);
        isFavouriteAlready(true);
      },
    );
    return returnValue;
  }

  Future<bool> removeFavourite({
    required String userId,
    required String deckId,
  }) async {
    bool returnValue = false;
    processing(true);
    var results = await service.removeFavorite(userId: userId, deckId: deckId);
    results.fold(
      (failure) {
        MessageService.showSnackBar(message: failure.message);
        returnValue = false;
        processing(false);
      },
      (right) {
        returnValue = true;
        processing(false);
        isFavouriteAlready(false);
      },
    );
    return returnValue;
  }
}
