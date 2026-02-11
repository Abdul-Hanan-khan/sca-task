import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:word_up/core/error/failures.dart';
import 'package:word_up/core/routes/app_routes.dart';
import 'package:word_up/core/utills/enums.dart';
import 'package:word_up/modules/authentication/model/auth_model.dart';
import 'package:word_up/modules/authentication/service/auth_service.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';

class SplashController extends GetxController {
  AuthService authService ;

  var sessionService = Get.find<SessionService>();

  SplashController({required this.authService});

  @override
  void onInit() {
    print("splash controller init");
    getSession();
    // TODO: implement onInit
    super.onInit();
    // getDeckById("SEvw6MJXUpBNR6F9N9Ng");
  }

  getSession() async {
    await sessionService.getSessionInfo();
    print("User access token"+sessionService.userId);
    if (sessionService.userId.isEmpty) {
      await Future.delayed(Duration(seconds: 4));
        Get.offAllNamed(AppRoutes.login);
        // Get.offAllNamed(AppRoutes.dashboard);
    } else {
      await Future.wait([
        authService.getUser(userId: sessionService.userId),
        Future.delayed(Duration(seconds: 4)),
      ]).then((value) {
        print("inside action of splash");
        if (value[0] != null) {
          processUserResults(value[0]);
        }
      });
    }
  }


  processUserResults(Either<Failure, AppUser> result) {
    result.fold((failure) {
      Get.offAllNamed(AppRoutes.login);
    }, (success) async {
      sessionService.user = success;
      Get.offAllNamed(AppRoutes.dashboard);
    });
  }





  // Future<void> getDeckById(String deckId) async {
  //   try {
  //     final querySnapshot = await FirebaseFirestore.instance
  //         .collection('decks')
  //         .where('deck_id', isEqualTo: deckId)
  //         .limit(1)
  //         .get();
  //
  //     if (querySnapshot.docs.isEmpty) {
  //       print('No deck found for deck_id: $deckId');
  //       return;
  //     }
  //
  //     final doc = querySnapshot.docs.first;
  //     final deckJson = doc.data();
  //
  //     print('Deck JSON:');
  //     log(deckJson.toString());
  //     print('Deck JSON:');
  //
  //   } catch (e) {
  //     print('Error fetching deck: $e');
  //   }
  // }


}
