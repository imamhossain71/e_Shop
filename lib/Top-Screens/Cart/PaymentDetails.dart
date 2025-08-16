import 'package:e_commerce/Constatnt/Utils.dart';
import 'package:e_commerce/Top-Screens/Cart/PaymentController.dart';
import 'package:e_commerce/Top-Screens/Screens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentDetails extends StatefulWidget {
  var price;
  PaymentDetails({Key? key, required this.price}) : super(key: key);

  @override
  State<PaymentDetails> createState() => _PaymentDetailsState();
}

class _PaymentDetailsState extends State<PaymentDetails> {
  var controller = PaymentController();
  String selectedValue = "cash on delivery";
  bool _isSelected = false;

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
          "Payment Details",
          style: GoogleFonts.zenKurenaido(
            fontStyle: FontStyle.normal,
            decoration: TextDecoration.none,
            fontSize: 34.sp,
            fontWeight: FontWeight.w900,
            color: Colors.lightBlue,
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.w),
        child: Column(
          children: [
            Container(
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      "assets/images/onlinePayment.jpg",
                    ),
                    fit: BoxFit.fill),
                borderRadius: BorderRadius.circular(15.r),
                border: Border.all(width: 2.w, color: Colors.lightBlue),
                color: Colors.white,
              ),
            ),
            SizedBox(height: 15.h),
            Text(
              "Please select a payment method.",
              style: GoogleFonts.zenKurenaido(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: Colors.lightBlue,
                fontStyle: FontStyle.normal,
              ),
            ),
            SizedBox(height: 20.w),
            Column(
              children: [
                ListTile(
                  trailing: Radio<String>(
                    value: 'cash on delivery',
                    groupValue: selectedValue,
                    onChanged: (value) {
                      setState(() {
                        selectedValue = value!;
                        _isSelected = false;
                      });
                    },
                  ),
                  title: Text('Cash on Delivery'),
                ),
                ListTile(
                  trailing: Radio<String>(
                    value: 'stripe payment',
                    groupValue: selectedValue,
                    onChanged: (value) {
                      setState(() {
                        selectedValue = value!;
                        _isSelected = true;
                      });
                    },
                  ),
                  title: Text('Stripe Payment'),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _isSelected
                  ? () {
                      if (selectedValue == "stripe payment") {
                        controller.makePayment(amount: widget.price.toString(), currency: 'USD');
                      }
                    }
                  : null,
              child: Text(
                "Payment",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                  fixedSize: Size(120.w, 40.h),
                  primary: Colors.lightBlue,
                  shape: RoundedRectangleBorder()),
            ),
            SizedBox(height: 30.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.arrow_back_ios_new_outlined, size: 15.w),
                  label: Text(
                    "Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                      fixedSize: Size(170.w, 50.h),
                      primary: Colors.lightBlue,
                      shape: RoundedRectangleBorder()),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (BuildContext context) => Screens()),
                        (route) => false);
                    Utils.showSnackBar("Order successfully placed");
                  },
                  icon: Icon(Icons.check_circle_outlined),
                  label: Text(
                    "Confirm Order",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                      fixedSize: Size(170.w, 50.h),
                      primary: Colors.lightBlue,
                      shape: RoundedRectangleBorder()),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
