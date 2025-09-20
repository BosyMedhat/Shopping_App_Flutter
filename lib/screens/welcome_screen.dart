
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'signup_screen.dart';
import 'signin_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Shopping App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/local_product.jpg', width: 100, height: 100),
                SizedBox(width: 12),
                Image.network('https://picsum.photos/100'),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'shoppingTitle',
              style: TextStyle(
                  fontFamily: 'Suwannaphum',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink),
            ).tr(),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const SignupScreen())),
              child: Text('signUp').tr(),
            ),
            TextButton(
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const SigninScreen())),
              child: Text('signIn').tr(),
            ),
          ],
        ),
      ),
    );
  }
}
