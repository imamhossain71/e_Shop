import 'package:e_commerce/Firebase-Logic/GoogleSignInProvider.dart';
import 'package:e_commerce/Authentication/ResetPassword.dart';
import 'package:e_commerce/Authentication/Sign_in_via_number.dart';
import 'package:e_commerce/Authentication/Sign_up.dart';
import 'package:e_commerce/Firebase-Logic/PictureLogic.dart';
import 'package:e_commerce/Top-Screens/HomeScreen/HomeScreen.dart';
import 'package:e_commerce/Top-Screens/Screens.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Constatnt/Social_Buttons.dart';

class Sign_in extends StatefulWidget {
  const Sign_in({Key? key}) : super(key: key);

  @override
  State<Sign_in> createState() => _Sign_inState();
}

class _Sign_inState extends State<Sign_in> {

  final _formKey = GlobalKey<FormState>();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  bool _obscure = true;

  var email = "";
  var password = "";
  final storage = new FlutterSecureStorage();

  userLogin() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(child: CircularProgressIndicator()),
    );
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      var authCredential = userCredential.user;
      await storage.write(key: "uid", value: userCredential.user?.uid);
      if (authCredential!.uid.isNotEmpty) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Screens()));
      } else {
        Fluttertoast.showToast(msg: "Something is wrong");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Fluttertoast.showToast(msg: "No user found for that email.");
      } else if (e.code == 'wrong-password') {
        Fluttertoast.showToast(msg: "Wrong password provided for that user.");
      }
    }
  }

  signInScreen() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 30.h),
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Material(
              type: MaterialType.transparency,
              child: Text(
                "Sign In",
                style: GoogleFonts.zenKurenaido(
                  fontStyle: FontStyle.normal,
                  decoration: TextDecoration.none,
                  fontSize: 38.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.lightBlue,
                ),
              ),
            ),
            SizedBox(height: 40.h),
            TextFormField(
              controller: _emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter Email';
                } else if (!value.contains('@')) {
                  return 'Please Enter Valid Email';
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: "Email",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                prefixIcon: Icon(Icons.email,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(
                  onPressed: null,
                  icon: Icon(
                    Icons.check_circle_outlined,
                    color: Colors.lightBlue,
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            TextFormField(
              controller: _passwordController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter Password';
                }
                return null;
              },
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: "Password",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                prefixIcon: Icon(
                  Icons.lock,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                  icon: _obscure
                      ? Icon(Icons.visibility_off_outlined, color: Colors.lightBlue)
                      : Icon(Icons.visibility_outlined, color: Colors.lightBlue),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Row(children: [
              Spacer(),
              TextButton(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ResetPassword())),
                child: Text('Forgot Password',
                    style: TextStyle(
                      color: Colors.lightBlue,
                    )),
              ),
            ]),
            SizedBox(height: 30.h),
            TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  setState(() {
                    email = _emailController.text;
                    password = _passwordController.text;
                  });
                  userLogin();
                }
              },
              child: Text('Sign in', style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),),
              style: TextButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                primary: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 40.0,
                  vertical: 18.0,
                ),
                shape: RoundedRectangleBorder(),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => Signin_via_number())),
              child: Text('Sign-up Via Number',
                  style: TextStyle(
                    color: Colors.lightBlue,
                  )),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SocialButton(
                  backgroundColor: Colors.lightBlue,
                  icon: FontAwesomeIcons.facebookF,
                  onPressed: () {
                    _launchInBrowser('https://www.facebook.com');
                  },
                ),
                SocialButton(
                  backgroundColor: Colors.red,
                  icon: FontAwesomeIcons.google,
                  onPressed: () {
                    // final gProvider = Provider.of<GoogleSignInProvider>(
                    //     context,
                    //     listen: false);
                    // gProvider.googleLogIn();
                    // SignUpStyle.gSignUp();
                  },
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text("Don\'t have an account?"),
            SizedBox(height: 16.h),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Sign_up()));
                clearText();
              },
              child: Text('Sign up', style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),),
              style: TextButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                primary: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 40.0,
                  vertical: 18.0,
                ),
                shape: RoundedRectangleBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void clearText() {
    _emailController.clear();
    _passwordController.clear();
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: SafeArea(
          child: StreamBuilder(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container(
                    color: Colors.white,
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.lightBlue),
                    ),
                  );
                } else if (snapshot.hasData) {
                  return Screens();
                } else if (snapshot.hasError) {
                  return Container(
                      child: Center(child: Text("Something went wrong")));
                } else {
                  return signInScreen();
                }
              }),
        ),
      ),
    );
  }
}
Future<void> _launchInBrowser(String url) async {
  if (!await launch(
    url,
    forceSafariVC: false,
    forceWebView: false,
    headers: <String, String>{'my_header_key': 'my_header_value'},
  )) {
    throw 'Could not launch $url';
  }
}