import 'dart:io';
import 'package:ewallet/views/nav/nav_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class LoginService {
  login({context, email, password}) async {
    final ctx = context ?? Get.context!;

    showDialog(
        context: ctx,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Dialog(
            backgroundColor: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SpinKitThreeInOut(
                    color: Colors.black,
                  ),
                ]),
          );
        });
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (cred.user != null) {
        Get.to(() => NavView());
        Get.snackbar("Congratulations!", "Successfully Login");
        return 'Success';
      }

      return;
    } on FirebaseAuthException catch (e) {
      Navigator.pop(ctx);

      if (e.code == 'user-not-found') {
        showAlert(
            title: 'Error',
            text: "No user found for that email.",
            context: ctx);
        return;
      } else if (e.code == 'wrong-password') {
        showAlert(
            title: 'Error',
            text: "Wrong password provided for that user.",
            context: ctx);
        return;
      } else {
        showAlert(title: 'Error', text: "Login Failed", context: ctx);
        return print(e.message);
      }
    } on SocketException catch (e) {
      Navigator.pop(ctx);
      showAlert(title: 'Time Out', text: e.message.toString(), context: ctx);
    } catch (e) {
      Navigator.pop(ctx);
      showAlert(
          title: 'Something Went Wrong', text: e.toString(), context: ctx);
    }
  }

  showAlert({required String title, required String text, context}) {
    Get.snackbar(title, text);
  }
}