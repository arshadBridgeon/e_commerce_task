import 'package:e_c_task/model/product_model.dart';
import 'package:e_c_task/screens/home.dart';
import 'package:e_c_task/screens/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Authgate extends StatelessWidget {
  const Authgate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), 
      builder: (context, snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return Scaffold(
            body: Center(child: CircularProgressIndicator(),),
          );
        }
        if(snapshot.hasData){
          return HomePge();
        }
        return LoginPage();
      },);
  }
}