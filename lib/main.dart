import 'package:flutter/material.dart';
import 'package:gelther/pages/cart_page.dart';
import 'package:gelther/pages/checkout_page.dart';
import 'package:gelther/pages/checkout_success_page.dart';
import 'package:gelther/pages/detail_chat_page.dart';
import 'package:gelther/pages/edit_profile_page.dart';
import 'package:gelther/pages/home/main_page.dart';
import 'package:gelther/pages/product_page.dart';
import 'package:gelther/pages/sign_in_page.dart';
import 'package:gelther/pages/sign_up_page.dart';
import 'package:gelther/pages/splash_page.dart';
import 'package:gelther/providers/auth_provider.dart';
import 'package:gelther/providers/product_provider.dart';
import 'package:provider/provider.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          '/': (context) => const SplashPage(),
          '/sign-in': (context) => SignInPage(),
          '/sign-up': (context) => SignUpPage(),
          '/home': (context) => const MainPage(),
          '/chat-detail': (context) => const DetailChatPage(),
          '/edit-profile': (context) => const EditProfilePage(),
          '/product': (context) => ProductPage(),
          '/cart': (context) => CartPage(),
          '/checkout': (context) => CheckoutPage(),
          '/checkout-success': (context) => CheckoutSuccessPage(),
        },
      ),
    );
  }
}
