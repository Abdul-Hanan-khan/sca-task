import 'package:get/get.dart';
import 'package:word_up/core/utills/app_assets.dart';
import 'package:word_up/core/utills/enums.dart';

class AppUser {
  String id;
  String userId;
  RxString fullName;
  RxString email;
  String status;
  String profileImageURL;
  Rx<UserType> userType;
  bool isSubscriptionExpired;
  bool isSubscriptionPurchased;
  int bestScore;
  int favoriteCount;
  int totalGamesCount;

  AppUser({
    this.id = '',
    this.userId = '',
    RxString? fullName,
    RxString? email,
    this.status = '',
    this.profileImageURL = '',
    UserType? userType,
    this.isSubscriptionExpired = false,
    this.isSubscriptionPurchased = false,
    this.bestScore = 0,
    this.favoriteCount = 0,
    this.totalGamesCount = 0,
  })  : fullName = fullName ?? RxString(''),
        email = email ?? RxString(""),
        userType = (userType ?? UserType.customer).obs;

  AppUser.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? '',
        userId = json['userId'] ?? '',
        fullName = RxString(json['fullName'] ?? ''),
        email = RxString(json['email'] ?? ''),
        status = json['status'] ?? '',
        bestScore = json['best_score'] ?? 0,
        favoriteCount = json['favorite_count'] ?? 0,
        totalGamesCount = json['total_games'] ?? 0,
        userType = UserType.customer.obs,
        isSubscriptionExpired = false,
        isSubscriptionPurchased = false,
        profileImageURL = json['profileImageUrl'] ?? AppAssets.iconUser {
    String userTypeString = json['userType'] ?? "guest";
    userType.value = UserType.fromRawValue(userTypeString);
  }
}
