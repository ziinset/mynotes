// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/app/modules/home/views/home_view.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;
  Future<void> login(String email, String password, BuildContext context) async {
    try {
      final AuthResponse res = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final User? user = res.user;
      if (user != null) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeView()),
          (route) => false,
        );
      }
    } on AuthException catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            e.message,
            style: TextStyle(
              color: Colors.white,
            ), // TextStyle
          ), // Text
        ), // SnackBar
      );
    } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            e.toString(),
            style: TextStyle(
              color: Colors.white,
            ), // TextStyle
          ), // Text
        ), // SnackBar
      );
    }
  }
}
