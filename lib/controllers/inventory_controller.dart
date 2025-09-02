import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/added_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/loader_overlay/loader_overlay.dart';
import 'package:cloud_kitchen_app/models/dish_model.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/services/inventory_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class InventoryController extends ChangeNotifier {
  StreamSubscription? inventorySubscription;
  User? user = AuthService().getcurrentuser();
  bool isLoading = false;
  int itemLimit = 5;
  void increaseItemLimit() {
    itemLimit += 5;
    notifyListeners();
    listenDishes();
  }

  int? totalCount;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void getTotalCount() async {
    totalCount = await InventoryService().getTotalInventoryCount();
    notifyListeners();
  }

  List<DishModel> dishes = [];

  void listenDishes() {
    inventorySubscription?.cancel();
    inventorySubscription =
        InventoryService().listenInventory(limit: itemLimit).listen((snapshot) {
      setLoading(true);
      for (var doc in snapshot.docChanges) {
        final dish = DishModel.fromMap(doc.doc.data() as Map<String, dynamic>);
        if (doc.type == DocumentChangeType.added) {
          final index = dishes.indexWhere((a) => a.docID == dish.docID);
          if (index == -1) {
            dishes.add(dish);
          }
        } else if (doc.type == DocumentChangeType.modified) {
          final index = dishes.indexWhere((a) => a.docID == dish.docID);
          if (index != -1) {
            if (dishes[index] != dish) {
              dishes[index] = dish;
            }
          }
        } else if (doc.type == DocumentChangeType.removed) {
          dishes.removeWhere((a) => a.docID == dish.docID);
        }
      }
      dishes.sort((a, b) => b.createdOn.compareTo(a.createdOn));
      isLoading = false;
      getTotalCount();
      notifyListeners();
    });
  }

  File? imageFile;
  void setImageFile(File? file) {
    imageFile = file;
    notifyListeners();
  }

  String? imageUrl;
  void setImageUrl(String? url) {
    imageUrl = url;
    notifyListeners();
  }

  final TextEditingController dishNameController = TextEditingController();
  final TextEditingController dishPriceController = TextEditingController();

  InventoryController() {
    getTotalCount();
    listenDishes();
    dishNameController.addListener(() {
      notifyListeners();
    });
    dishPriceController.addListener(() {
      notifyListeners();
    });
  }

  Future<void> addDish(BuildContext context) async {
    if (!isValid()) return;
    LoaderOverlay.show();
    DishModel dish = DishModel(
      dishName: dishNameController.text.trim(),
      dishPrice: dishPriceController.text.trim(),
      dishInStock: true,
      createdOn: DateTime.now(),
      lastUpdatedOn: DateTime.now(),
    );

    try {
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('dish_pic/${user!.uid}/${dish.dishName}');
      await storageRef.putFile(imageFile!);
      final imageUrl = await storageRef.getDownloadURL();
      print('Image URL: $imageUrl');
      dish.dishPhotoURL = imageUrl;
      dish.dishPhotoRef = storageRef.fullPath;

      final isSaved = await InventoryService().addDish(dish);
      if (isSaved) {
        Navigator.pop(context);
        AddedSuccessfullyBottomsheet().show(context);
        clearFeilds();
        LoaderOverlay.hide();

        notifyListeners();
      } else {
        LoaderOverlay.hide();
        Fluttertoast.showToast(
          msg: "Failed to add dish",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16,
        );
      }
    } catch (e, stackTrace) {
      debugPrint('Error adding dish: $e\nStack trace: $stackTrace');
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "Error adding dish. Please try again.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16,
      );
    }
  }

  Future<void> updateDish(BuildContext context, DishModel dish) async {
    if (!isValid()) return;
    LoaderOverlay.show();

    try {
      DishModel updatedDish = DishModel(
        docID: dish.docID,
        dishName: dishNameController.text.trim(),
        dishPrice: dishPriceController.text.trim(),
        dishInStock: dish.dishInStock,
        dishPhotoURL: dish.dishPhotoURL,
        dishPhotoRef: dish.dishPhotoRef,
        createdOn: dish.createdOn,
        lastUpdatedOn: DateTime.now(),
        restaurantDocID: dish.restaurantDocID,
      );

      if (imageFile != null) {
        final storageRef = FirebaseStorage.instance
            .ref()
            .child('dish_pic/${user!.uid}/${updatedDish.dishName}');
        await storageRef.putFile(imageFile!);
        final newImageUrl = await storageRef.getDownloadURL();
        updatedDish.dishPhotoURL = newImageUrl;
        updatedDish.dishPhotoRef = storageRef.fullPath;
      }

      final isUpdated = await InventoryService().updateDish(updatedDish);
      if (isUpdated) {
        Navigator.pop(context);
        LoaderOverlay.hide();
        Fluttertoast.showToast(
          msg: "Dish updated successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16,
        );
        clearFeilds();

        notifyListeners();
      } else {
        LoaderOverlay.hide();
        Fluttertoast.showToast(
          msg: "Failed to update dish",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16,
        );
      }
    } catch (e, stackTrace) {
      debugPrint('Error updating dish: $e\nStack trace: $stackTrace');
      LoaderOverlay.hide();
      Fluttertoast.showToast(
        msg: "Error updating dish. Please try again.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16,
      );
    }
  }

  Future<void> updateStockStatus(String docID, bool inStock) async {
    await InventoryService().updateStockStatus(docID, inStock);
  }

  bool isValid() {
    if (dishNameController.text.isEmpty) {
      return false;
    }
    if (dishPriceController.text.isEmpty) {
      return false;
    }
    if (imageFile == null && (imageUrl == null || imageUrl!.isEmpty)) {
      return false;
    }
    return true;
  }

  void loadData(DishModel dish) {
    dishNameController.text = dish.dishName;
    dishPriceController.text = dish.dishPrice;
    imageUrl = dish.dishPhotoURL;
    notifyListeners();
  }

  void clearFeilds() {
    dishNameController.clear();
    dishPriceController.clear();
    imageFile = null;
    imageUrl = null;
    notifyListeners();
  }

  void clearDatas() {
    inventorySubscription?.cancel();
    dishes.clear();
    itemLimit = 5;
    totalCount = null;
  }

  @override
  void dispose() {
    inventorySubscription?.cancel();
    dishNameController.dispose();
    dishPriceController.dispose();
    inventorySubscription?.cancel();
    dishes.clear();
    super.dispose();
  }
}
