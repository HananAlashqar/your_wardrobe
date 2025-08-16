import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:your_wardrobe/firebase_options.dart';
import 'package:your_wardrobe/pages/signIn.dart';
import 'package:your_wardrobe/pages/verify_email.dart';
import 'package:your_wardrobe/provider/cart.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:your_wardrobe/provider/google_signIn.dart';
import 'package:your_wardrobe/shared/snackbar.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print('Firebase apps count: ${Firebase.apps.length}');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
    providers: [
    ChangeNotifierProvider(create: (context) {
    return Cart();
    }),
    ChangeNotifierProvider(create: (context) {
     return GoogleSignInProvider();
    }),
    ],
    child: MaterialApp(
    title: "myApp",
    debugShowCheckedModeBanner: false,
    home: StreamBuilder(
    stream: FirebaseAuth.instance.authStateChanges(),
    builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
    return Center(
    child: CircularProgressIndicator(
    color: Colors.white,
      ));
    } else if (snapshot.hasError) {
    return showSnackBar(context, "Something went wrong");
    } else if (snapshot.hasData) {
     return VerifyEmailPage(); // home() OR verify email
     } else {
    return Login();
     }
     },
    ),
    ),
    );
  }
}
