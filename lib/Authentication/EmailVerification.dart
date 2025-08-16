import 'dart:async';
import 'package:e_commerce/Authentication/Sign_in.dart';
import 'package:e_commerce/Constatnt/Utils.dart';
import 'package:e_commerce/Top-Screens/Screens.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';

class EmailVerification extends StatefulWidget {
  String email;
  EmailVerification({Key? key, required this.email}) : super(key: key);

  @override
  _EmailVerificationState createState() => _EmailVerificationState(email);
}

class _EmailVerificationState extends State<EmailVerification> {
  late String email;
  _EmailVerificationState(this.email);
  bool isEmailVerified = false;
  bool canResendEmail = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;

    if(!isEmailVerified){
      sendVerificationEmail();

      timer = Timer.periodic(
        Duration(seconds: 3), (_) => checkEmailVerified(),
      );
    }
  }

  void dispose(){
   timer?.cancel();
   super.dispose();
  }

  Future sendVerificationEmail() async {
    try {
      final user = FirebaseAuth.instance.currentUser!;
      await user.sendEmailVerification();
      setState(() => canResendEmail = false);
      await Future.delayed(Duration(seconds: 5));
      setState(() => canResendEmail = true);
    } catch (e){
      Utils.showSnackBar(e.toString());
    }
  }

  Future checkEmailVerified() async{
    await FirebaseAuth.instance.currentUser!.reload();
    setState(() {
      isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;
    });
    if(isEmailVerified) timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    if(isEmailVerified)
      return Screens();
    else
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(padding: EdgeInsets.symmetric(
            vertical: 10.w,
            horizontal: 12.w,
          ),
            child: Padding(
              padding: EdgeInsets.all(15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        size: 32,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Container(
                      alignment: Alignment.center,
                      width: MediaQuery.of(context).size.width * 0.7,
                      height: MediaQuery.of(context).size.height * 0.25,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100.r),
                        child: Image.asset(
                          'assets/images/OTP 1.jpg',
                        ),
                      )
                  ),
                  SizedBox(height: 50.h),
                  Text("Verify your email address",
                    textAlign: TextAlign.left,
                    style: GoogleFonts.zenKurenaido(
                      fontStyle: FontStyle.normal,
                      decoration: TextDecoration.none,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.lightBlue,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text("A verification link has been sent to your email.",
                    style: GoogleFonts.zenKurenaido( //supermercadoOne
                      fontStyle: FontStyle.normal,
                      decoration: TextDecoration.none,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.w),
                    child: SizedBox(
                      width: double.infinity,
                      height: 57.h,
                      child: ElevatedButton(
                        onPressed: !canResendEmail ? sendVerificationEmail : null,
                        style: ButtonStyle(
                          foregroundColor:
                          MaterialStateProperty.all<Color>(Colors.white),
                          backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.lightBlue),
                          shape:
                          MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(),
                          ),
                        ),
                        child: Padding(
                            padding: EdgeInsets.all(14.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.email,
                                  color: Colors.white,
                                  size: 24.w,
                                ),
                                SizedBox(width: 15.w),
                                Text(
                                  'Resent Email',
                                  style: TextStyle(fontSize: 22.sp),
                                ),
                              ],
                            )
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size.fromHeight(30)),
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut().then((value)=>Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (context) => Sign_in())));
                      },
                      child: Text("Cancel",
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: Colors.lightBlue,
                        ),
                      )
                  )
                ],
              ),
            ),
          ),
        ),
      );
  }
}

