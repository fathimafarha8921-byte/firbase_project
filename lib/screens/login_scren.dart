import 'dart:developer';
import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

import 'package:firbase_project/screens/userprofle.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScren extends StatefulWidget {
  const LoginScren({super.key});

  @override
  State<LoginScren> createState() => _LoginScrenState();
}

class _LoginScrenState extends State<LoginScren> {
  final GoogleSignIn signIn=GoogleSignIn.instance;
  String? error;
 final FirebaseMessaging _messaging=FirebaseMessaging.instance;
  
  Future<User?>_handleSignIn()async{
    try{
      await signIn.initialize(
        serverClientId: 
        "532674216951-9o1fk2k9vustn21n6vn2tj8a0b47som4.apps.googleusercontent.com"
      );
      final account=await signIn.authenticate();
      if (account==null){
        setState(() =>error="Sign in was cancelld");
        return null;
      }
      final auth=account.authentication;
      final credential=GoogleAuthProvider.credential(idToken: auth.idToken);
      final UserCredential=await FirebaseAuth.instance.signInWithCredential(credential);
      final user=UserCredential.user;
      return user;
    }on GoogleSignInException catch (e){
      if (e.code==GoogleSignInExceptionCode.canceled){
        setState(() {
          error="Sign in canceled by user";
        });
        return null;

      }else{
        setState(() {
          error="Error (${e.code}); ${e.description}";
          log(error.toString());
        });
        return null;
      }
    }
  }
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              decoration: InputDecoration(
                
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(19)
                )
              ),
            ),
            SizedBox(height: 20,),
            TextButton(onPressed: ()async{
              User? user=await _handleSignIn();
              if (user!=null){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>Userprofle(user:user)));
              }else{
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("user not found")));
              }
}, child:Text("Sign in with Google"),style: ButtonStyle(),)
          ],
        ),
      ),
    );
  }
}