/*import 'dart:ffi';

import 'package:email_auth/email_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Verify extends StatefulWidget {
  @override
  State<Verify> createState() => VerifyState();
}

class VerifyState extends State<Verify> {
  TextEditingController emailController = TextEditingController();
  TextEditingController Otp = TextEditingController();
  bool res = false;
  


  void SendOtp() async {
   EmailAuth = EmailAuth(sessionName: "Testing");
  }

  Future<void> otp() async {
    bool res = EmailAuth.sendOtp(  recipientMail: emailController.text,
      otpLength: 6,);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}*/
