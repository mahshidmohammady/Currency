import 'package:flutter/material.dart';
import 'package:mynewapp/view/pages/login/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(120, 110, 247, 1 ),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(120, 110, 247, 1 ) ,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Sign In",
                style: TextStyle(fontSize: 42,fontWeight: FontWeight.w900),
              ),
            ),
            Spacer(),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              //width: MediaQuery.of(context).size.width,
                child: LoginForm(),
            ),
            Spacer(flex: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('No Account yet?'),
                Text('Sign Up'),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}

