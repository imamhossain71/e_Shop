import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/Authentication/EmailVerification.dart';
import 'package:e_commerce/Authentication/Sign_in_via_number.dart';
import 'package:e_commerce/Firebase-Logic/GoogleSignInProvider.dart';
import 'package:e_commerce/Authentication/OTP_Screen.dart';
import 'package:e_commerce/Authentication/Sign_in.dart';
import 'package:e_commerce/Constatnt/Utils.dart';
import 'package:e_commerce/Constatnt/Social_Buttons.dart';
import 'package:e_commerce/Firebase-Logic/PictureLogic.dart';
import 'package:e_commerce/Top-Screens/HomeScreen/HomeScreen.dart';
import 'package:e_commerce/Top-Screens/Screens.dart';
import 'package:e_commerce/main.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Sign_up extends StatefulWidget {
  const Sign_up({Key? key}) : super(key: key);

  @override
  State<Sign_up> createState() => _Sign_upState();
}

class _Sign_upState extends State<Sign_up> {

  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  var name = "";
  var email = "";
  var password = "";
  var confirmPassword = "";
  bool _obscurePass = true;
  bool _obscureConfirmPass = true;

  void clearText() {
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }
  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  registration() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(child: CircularProgressIndicator()),
    );
      try {
        UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
        );
        var authCredential = userCredential.user;
        if(authCredential!.uid.isNotEmpty){
          Navigator.push(context, CupertinoPageRoute(builder: (_) => EmailVerification(email: email)));
        } else {
          Fluttertoast.showToast(msg: "Something went wrong");
        }
        await FirebaseFirestore.instance
            .collection('UserData')
            .doc(userCredential.user!.uid)
            .set({
          "FullName": _nameController.text.trim(),
          "Email": _emailController.text.trim(),
          "PhoneNumber": "01",
          "Password": _passwordController.text.trim(),
          "Address": "Enter your address",
          "ImageUrl": "https://firebasestorage.googleapis.com/v0/b/e-shop-273fa.appspot.com/o/UserProfile%2Ficon.jpg?alt=media&token=94932f6e-c31b-465f-b4d2-0e5c8715be3f",
        });
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          Fluttertoast.showToast(msg: "The account already exists for that email.");
        }
        // Utils.showSnackBar(e.message);
      }
  }

  signUpScreen() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Material(
              type: MaterialType.transparency,
              child: Text(
                'Sign Up',
                style: GoogleFonts.zenKurenaido(
                  fontStyle: FontStyle.normal,
                  decoration: TextDecoration.none,
                  fontSize: 36.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.lightBlue,
                ),
              ),
            ),
            SizedBox(height: 30.h),
            TextFormField(
              controller: _nameController,
              onChanged: (value) {
                name = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter Your Name';
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: "Name",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.person,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(onPressed: null,
                  icon: Icon(Icons.check_circle_outlined,
                    color: Colors.lightBlue,
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            TextFormField(
              controller: _emailController,
              onChanged: (value) {
                email = value;
              },
              validator: (email) {
                if(RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                  return null;
                }
                else{
                  return "Enter a valid email";
                }
              },
              decoration: InputDecoration(
                hintText: "Email",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                border: UnderlineInputBorder(),
                prefixIcon: Icon(Icons.mail,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(onPressed: null,
                  icon: Icon(Icons.check_circle_outlined,
                    color: Colors.lightBlue,
                  ),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            TextFormField(
              controller: _passwordController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (pass) {
                if(RegExp(r"^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$").hasMatch(pass!)){
                  return null;
                }
                else{
                  return "Minimum 8 character long with special character, uppercase & lowercase\n"
                      "letter with number";
                }
              },
              obscureText: _obscurePass,
              decoration: InputDecoration(
                hintText: "Password",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                prefixIcon: Icon(Icons.lock,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePass = !_obscurePass;
                    });
                  },
                  icon: _obscurePass?Icon(Icons.visibility_off_outlined, color: Colors.lightBlue):Icon(Icons.visibility_outlined, color: Colors.lightBlue),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPass,
              validator: (value) {
                if(_passwordController.text!=_confirmPasswordController.text){
                  return "Password does not match";
                }
              },
              decoration: InputDecoration(
                hintText: "Confirm Password",
                hintStyle: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.normal,
                ),
                prefixIcon: Icon(Icons.lock,
                  color: Colors.lightBlue,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureConfirmPass = !_obscureConfirmPass;
                    });
                  },
                  icon: _obscureConfirmPass?Icon(Icons.visibility_off_outlined, color: Colors.lightBlue):Icon(Icons.visibility_outlined, color: Colors.lightBlue),
                ),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.lightBlue,
                    )
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.lightBlue,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          name = _nameController.text;
                          email = _emailController.text;
                          password = _passwordController.text;
                          confirmPassword = _confirmPasswordController.text;
                        });
                        registration();
                      }
                    },
                    child: Text('Sign up', style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      primary: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 30.0,
                        vertical: 15.0,
                      ),
                      shape: RoundedRectangleBorder(),
                    ),
                  ),
                ]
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
                    // final gProvider = Provider.of<GoogleSignInProvider>(context, listen: false);
                    // gProvider.googleLogIn();
                    // SignUpStyle.gSignUp();
                  },
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text("Already have an account?"),
            SizedBox(height: 16.h),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Sign_in()));
                clearText();
              },
              child: Text('Sign in', style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),),
              style: TextButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                primary: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 30.0,
                  vertical: 15.0,
                ),
                shape: RoundedRectangleBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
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
                  return signUpScreen();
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