import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../repository/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _repo = AuthRepository();
  Rxn<User> currentUser = Rxn<User>();

  RxBool isLoading = false.obs;

  loginWithGoogle() async {
    try {
      isLoading.value = true;

      final user = await _repo.signInWithGoogle();

      if (user != null) {
        currentUser.value = user;

        Get.snackbar("Success", "Login successful");
      } else {
        Get.snackbar("Error", "Login failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _repo.logout();

      currentUser.value = null;

      Get.snackbar(
        "Logged Out",
        "You have been logged out successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
