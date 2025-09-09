import 'dart:async';

import 'package:cloud_kitchen_app/models/owner_info_model.dart';
import 'package:cloud_kitchen_app/models/restaurant_model.dart';
import 'package:cloud_kitchen_app/services/owner_info_service.dart';
import 'package:flutter/material.dart';

class ProfileController extends ChangeNotifier {
  StreamSubscription? ownerInfoSubscription;
  StreamSubscription? restaurantInfoSubscription;
  OwnerInfoModel? ownerInfo;
  RestaurantModel? restaurantInfo;

  void listenOwnerInfo() {
    ownerInfoSubscription?.cancel();
    ownerInfoSubscription =
        OwnerInfoService().getOwnerInfoStream().listen((snapshot) {
      if (snapshot.exists) {
        ownerInfo =
            OwnerInfoModel.fromJson(snapshot.data() as Map<String, dynamic>);
        notifyListeners();
      }
    });

    restaurantInfoSubscription?.cancel();
    restaurantInfoSubscription =
        OwnerInfoService().getRestaurantInfoStream().listen((snapshot) {
      if (snapshot.exists) {
        restaurantInfo =
            RestaurantModel.fromJson(snapshot.data() as Map<String, dynamic>);
        notifyListeners();
      }
    });
  }

  ProfileController() {
    listenOwnerInfo();
  }

  void clearDatas() {
    ownerInfoSubscription?.cancel();
    ownerInfo = null;
    restaurantInfoSubscription?.cancel();
    restaurantInfo = null;
  }

  @override
  void dispose() {
    ownerInfoSubscription?.cancel();
    ownerInfo = null;
    restaurantInfoSubscription?.cancel();
    restaurantInfo = null;
    super.dispose();
  }
}
