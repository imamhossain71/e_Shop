import 'package:e_commerce/Top-Screens/Category/Chiffon/Chiffon.dart';
import 'package:e_commerce/Top-Screens/Category/Chikankari/Chikankari.dart';
import 'package:e_commerce/Top-Screens/Category/FullSleeveShirt/FullSleeveShirt.dart';
import 'package:e_commerce/Top-Screens/Category/HalfSleeveShirt/HalfSleeveShirt.dart';
import 'package:e_commerce/Top-Screens/Category/Jacquard/Jacquard.dart';
import 'package:e_commerce/Top-Screens/Category/Lawn/Lawn.dart';
import 'package:e_commerce/Top-Screens/Category/MensPunjabi/MensPunjabi.dart';
import 'package:e_commerce/Top-Screens/Category/Organza/Organza.dart';
import 'package:e_commerce/Top-Screens/Category/PoloTShirt/PoloTShirt.dart';
import 'package:e_commerce/Top-Screens/Category/Saree/Saree.dart';
import 'package:e_commerce/Top-Screens/Category/SearchModel.dart';
import 'package:e_commerce/Top-Screens/Profile/WishList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Category extends StatefulWidget {
  const Category({Key? key}) : super(key: key);

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  Icon customSuffix = Icon(Icons.check_circle_outline);

  @override
  Widget build(BuildContext context) {

    List<CategoryModel> allCategory = [
      CategoryModel(
          title: "Men's Punjabi",
          image: "assets/images/Mens_Punjabi.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => MensPunjabi()))),
      CategoryModel(
          title: "Men's Short Sleeve Shirt",
          image: "assets/images/ShortSleeveShirt.jpg",
          onPress: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => HalfSleeveShirt()))),
      CategoryModel(
          title: "Men's Full Sleeve Shirt",
          image: "assets/images/FullSleeveShirt.jpg",
          onPress: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => FullSleeveShirt()))),
      // CategoryModel(
      //     title: "Men's Short Sleeve T-Shirt",
      //     image: "assets/images/HalfSleeveTShirt.jpg",
      //     onPress: () => Navigator.of(context).push(
      //         MaterialPageRoute(builder: (context) => HalfSleeveTShirt()))),
      CategoryModel(
          title: "Men's Polo T-Shirt",
          image: "assets/images/Polo_T-Shirt.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => PoloTShirt()))),
      // CategoryModel(
      //     title: "Men's Plain T-Shirt",
      //     image: "assets/images/PlainTShirt.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => PlainTShirt()))),
      // CategoryModel(
      //     title: "Men's Jacket & Sweater",
      //     image: "assets/images/Mens_Jacket_Sweater.jpg",
      //     onPress: () => Navigator.of(context).push(
      //         MaterialPageRoute(builder: (context) => MensJacketSweater()))),
      CategoryModel(
          title: "Women's Saree",
          image: "assets/images/saree.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Saree()))),
      // CategoryModel(
      //     title: "Women's Ethnic Kurti",
      //     image: "assets/images/Ethnic-Kurti.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => EthnicKurti()))),
      // CategoryModel(
      //     title: "Women's Ethnic Suit",
      //     image: "assets/images/Ethnic-Suit.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => EthnicSuit()))),
      CategoryModel(
          title: "Women's Pakistani Organza",
          image: "assets/images/Organza.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Organza()))),
      CategoryModel(
          title: "Women's Pakistani Lawn",
          image: "assets/images/Lawn.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Lawn()))),
      CategoryModel(
          title: "Women's Indian Chikankari",
          image: "assets/images/Chikankari.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Chikankari()))),
      CategoryModel(
          title: "Women's Indian Jacquard",
          image: "assets/images/Jacquard.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Jacquard()))),
      CategoryModel(
          title: "Women's Pakistani Chiffon",
          image: "assets/images/Chiffon.jpg",
          onPress: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => Chiffon()))),
      // CategoryModel(
      //     title: "Women's Unstitched Prints",
      //     image: "assets/images/UnstitchedPrints.jpg",
      //     onPress: () => Navigator.of(context).push(
      //         MaterialPageRoute(builder: (context) => UnstitchedPrints()))),
      // CategoryModel(
      //     title: "Women's Tops",
      //     image: "assets/images/Tops.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => WomensTops()))),
      // CategoryModel(
      //     title: "Women's Sweater",
      //     image: "assets/images/Womens-Sweater.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => WomensSweater()))),
      // CategoryModel(
      //     title: "Kid's Punjabi",
      //     image: "assets/images/Kids-Punjabi.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => KidsPunjabi()))),
      // CategoryModel(
      //     title: "Kid's Dresses",
      //     image: "assets/images/Kids-Dress.jpg",
      //     onPress: () => Navigator.of(context)
      //         .push(MaterialPageRoute(builder: (context) => KidsDress()))),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xfff7f6fb),
        leading: Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Color(0xfff7f6fb),
            child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.lightBlue,
                )),
          ),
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
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: GestureDetector(
              onTap: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => WishList())),
              child: Icon(Icons.favorite_outlined,
                  color: Colors.lightBlue, size: 30.w),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 5.w,
          vertical: 10.w,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              child: Container(
                height: 60.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.lightBlue, width: 1.5)),
                child: Center(
                  child: TextField(
                    controller: searchController,
                    onTap: (){
                      setState(() {
                        if(this.customSuffix.icon == Icons.check_circle_outlined){
                          this.customSuffix = Icon(Icons.cancel_outlined);
                        } else {
                          this.customSuffix = Icon(Icons.check_circle_outlined);
                        }
                        searchQuery = "";
                        searchController.text = "";
                      });
                    },
                    onChanged: (value){
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                      hintText: 'Search by category',
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
                      prefixIcon: Icon(Icons.search_outlined),
                      suffixIcon: customSuffix,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Expanded(
              child: ListView.builder(
                itemCount: allCategory.length,
                itemBuilder: (context, index) {
                  final categoryDetails = allCategory[index];
                  String category = allCategory[index].title;
                  if(category.toLowerCase().contains(searchQuery)) {
                    return CategoryTemplate(
                      imagePath: categoryDetails.image,
                      categoryName: categoryDetails.title,
                      onPressed: categoryDetails.onPress,
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  CategoryTemplate({
    required String imagePath,
    required String categoryName,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 15.w, horizontal: 10.w),
      child: Material(
        elevation: 10,
        borderRadius: BorderRadius.all(Radius.circular(15.r)),
        child: Container(
          // padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15.r)),
          ),
          height: 330.h,
          child: Stack(
            children: [
              Ink.image(
                image: AssetImage(imagePath),
                height: 330.h,
                width: double.infinity,
                fit: BoxFit.fitWidth,
                child: InkWell(
                  onTap: onPressed,
                ),
              ),
              Positioned(
                bottom: 20,
                right: 10,
                child: Container(
                  width: 225.w,
                  color: Colors.black54,
                  padding: EdgeInsets.symmetric(
                    vertical: 5.w,
                    horizontal: 20.w,
                  ),
                  child: Text(
                    categoryName,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.zenKurenaido(
                      fontStyle: FontStyle.normal,
                      decoration: TextDecoration.none,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.fade,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
