import 'package:e_commerce/Firebase-Logic/CartProvider.dart';
import 'package:e_commerce/Firebase-Logic/GoogleSignInProvider.dart';
import 'package:e_commerce/Authentication/SpashScreen.dart';
import 'package:e_commerce/Constatnt/Utils.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Stripe.publishableKey = "pk_test_51LZ6EgBpqkm0MoQT99Oxko9Z0vPfsakvDOf6vguEwKLQW7fyOpD7HSxfPbhZVDDyWUdAVZqfhnpX0UfI9wxoEY0q00YcYK3LOe";
  await Stripe.instance.applySettings();
  runApp(MyApp());
}
final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(410, 837),
      builder: (BuildContext context, child){
        return MultiProvider(
          providers: [
            // ChangeNotifierProvider(create: (context) => GoogleSignInProvider()),
            ChangeNotifierProvider(create: (context) => CartProvider()),
          ],
          child: MaterialApp(
              scaffoldMessengerKey: Utils.messengerKey,
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              title: 'E-Shop',
              theme: ThemeData(
                primarySwatch: Colors.blue,
              ),
              home: SplashScreen(),
            ),
        );
      },
    );
  }
}
