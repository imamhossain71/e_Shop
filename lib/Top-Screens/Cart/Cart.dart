import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/Firebase-Logic/CartProvider.dart';
import 'package:e_commerce/Top-Screens/Cart/CartDetails.dart';
import 'package:e_commerce/Top-Screens/Cart/DeliveryDetails.dart';
import 'package:e_commerce/Top-Screens/Category/Category.dart';
import 'package:e_commerce/Top-Screens/Screens.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Cart extends StatefulWidget {
  const Cart({Key? key}) : super(key: key);

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  int quantity = 1;
  bool isTrue = true;
  var totalPrice;
  var temp;

  changeTotalPrice(int price, bool increase) {
    if (increase) {
      totalPrice += price;
    } else {
      totalPrice -= price;
    }
    Provider.of<CartProvider>(context, listen: false).reloadTotalPrice();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CartProvider>(context, listen: false).delayBuildTotalPrice();
    });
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 15.w),
          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("Users-Cart-Items")
                .doc(FirebaseAuth.instance.currentUser!.uid)
                .collection("Items")
                .snapshots(),
            builder:
                (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text("Something is wrong"),
                );
              } else if (snapshot.connectionState == ConnectionState.waiting) {
                return Container(
                  color: Colors.white,
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.lightBlue),
                  ),
                );
              } else if (snapshot.data!.docs.isEmpty) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Your Cart Is Empty',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.zenKurenaido(
                          fontStyle: FontStyle.normal,
                          decoration: TextDecoration.none,
                          fontSize: 34.sp,
                          fontWeight: FontWeight.w900,
                          color: Colors.lightBlue,
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Text(
                        'Looks Like You didn\'t \n add anything to your cart yet',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.zenKurenaido(
                          fontStyle: FontStyle.normal,
                          decoration: TextDecoration.none,
                          fontSize: 26.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.lightBlue,
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Center(
                        child: Container(
                          height: 60.h,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        Category())),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              elevation: 2,
                              primary: Theme.of(context).primaryColor,
                            ),
                            child: Text(
                              "Shop Now",
                              style: GoogleFonts.zenKurenaido(
                                fontStyle: FontStyle.normal,
                                decoration: TextDecoration.none,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                );
              } else {
                return ListView(
                  children: [
                    ListView.builder(
                        physics: ScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: snapshot.data == null
                            ? 0
                            : snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          DocumentSnapshot _documentSnapshot =
                              snapshot.data!.docs[index];
                          if (index == 0) {
                            totalPrice = 0;
                          }
                          totalPrice += (_documentSnapshot["Product-Price"] *
                              _documentSnapshot["Product-Quantity"]);

                          return CartProductCard(
                            ProductName: _documentSnapshot["Product-Name"],
                            ProductPrice: _documentSnapshot["Product-Price"],
                            ProductImage: _documentSnapshot["Product-Image"],
                            ProductCode: _documentSnapshot["Product-Code"],
                            ProductQuantity:
                                _documentSnapshot["Product-Quantity"],
                            ProductId: _documentSnapshot.id,
                            calculate: changeTotalPrice,
                          );
                        }),
                    SizedBox(height: 20.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 50.h,
                          width: 170.w,
                          decoration: BoxDecoration(
                            color: Colors.lightBlue,
                          ),
                          child: Center(
                            child: Consumer<CartProvider>(
                              builder: (_, __, ___) => Text(
                                "Total Price: ${totalPrice.toString()}",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) =>
                                      DeliveryDetails(price: totalPrice))),
                          icon: Icon(Icons.shopping_cart_checkout_outlined),
                          label: Text(
                            "Checkout",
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
                    ),
                    SizedBox(height: 10.w),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
