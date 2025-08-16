import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/Authentication/Sign_in.dart';
import 'package:e_commerce/Firebase-Logic/GoogleSignInProvider.dart';
import 'package:e_commerce/Top-Screens/Profile/ChangePassword.dart';
import 'package:e_commerce/Top-Screens/Profile/Edit_profile.dart';
import 'package:e_commerce/Top-Screens/Profile/WishList.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  var user = FirebaseAuth.instance.currentUser!;
  final storage = new FlutterSecureStorage();

  setDataToProfile(data) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            children: [
              SizedBox(
                height: 100.h,
                width: 100.w,
                child: Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                        width: 3.w, color: Colors.lightBlue.withOpacity(0.7)),
                    boxShadow: [
                      BoxShadow(
                          spreadRadius: 2.r,
                          blurRadius: 5.r,
                          color: Colors.lightBlue.withOpacity(0.5))
                    ],
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100.r),
                    child: Image.network(
                      data["ImageUrl"],
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                children: [
                  Text(
                    data["FullName"],
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.w),
                  Text(
                    data["Email"],
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        SizedBox(height: 30.h),
        ProfileMenu(
          text: data["PhoneNumber"],
          leading_icon: Icons.call,
          tail_icon: null,
        ),
        ProfileMenu(
          text: data["Address"],
          leading_icon: Icons.house,
          tail_icon: null,
        ),
        ProfileMenu(
          text: "Edit Profile",
          leading_icon: Icons.account_circle,
          press: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => EditProfile())),
          tail_icon: Icons.arrow_forward_ios,
        ),
        ProfileMenu(
          text: "Change Password",
          leading_icon: Icons.lock,
          press: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ChangePassword())),
          tail_icon: Icons.arrow_forward_ios,
        ),
        ProfileMenu(
          text: "My Wishlist",
          leading_icon: Icons.favorite_outlined,
          press: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => WishList())),
          tail_icon: Icons.arrow_forward_ios,
        ),
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
          child: SizedBox(
            width: double.infinity,
            height: 57.h,
            child: ElevatedButton(
              onPressed: () async {
                await storage.delete(key: "uid");
                await FirebaseAuth.instance.signOut().then((value) =>
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => Sign_in()),
                        (route) => false));
                // final gProvider =
                //     Provider.of<GoogleSignInProvider>(context, listen: false);
                // gProvider.logOut();
              },
              style: ButtonStyle(
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
                backgroundColor:
                    MaterialStateProperty.all<Color>(Colors.lightBlue),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(14.0),
                child: Text(
                  'Logout',
                  style: TextStyle(fontSize: 20.sp),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xfff7f6fb),
        iconTheme: IconThemeData(
          color: Colors.lightBlue,
        ),
        title: Text(
          "E-Shop",
          style: GoogleFonts.zenKurenaido(
            fontStyle: FontStyle.normal,
            decoration: TextDecoration.none,
            fontSize: 34.sp,
            fontWeight: FontWeight.w900,
            color: Colors.lightBlue,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 40.w, horizontal: 10.w),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("UserData")
              .doc(FirebaseAuth.instance.currentUser!.uid)
              .snapshots(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            var data = snapshot.data;
            if (data == null) {
              return Container(
                child: Center(
                    child: CircularProgressIndicator(color: Colors.lightBlue)),
              );
            }
            return setDataToProfile(data);
          },
        ),
      ),
    );
  }
}

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({
    Key? key,
    required this.text,
    this.press,
    required this.leading_icon,
    this.tail_icon,
  }) : super(key: key);

  final String text;
  final IconData leading_icon;
  final VoidCallback? press;
  final tail_icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
      child: TextButton(
        style: TextButton.styleFrom(
          primary: Colors.black,
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 15.w,
          ),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: Colors.lightBlue,
              width: 2,
            )
          ),
          backgroundColor: Colors.white,
        ),
        onPressed: press,
        child: Row(
          children: [
            Icon(
              leading_icon,
              color: Colors.lightBlue,
              size: 25,
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
            Icon(
                tail_icon,
              color: Colors.lightBlue,
            ),
          ],
        ),
      ),
    );
  }
}

