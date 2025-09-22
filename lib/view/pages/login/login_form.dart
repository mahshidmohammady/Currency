import 'package:flutter/material.dart';
import 'package:mynewapp/view/widgets/app_textfield.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextField(text: "Email", hintText: "your email"),
          SizedBox(height: 14),
          AppTextField(text: "password", hintText: 'your password'),
          SizedBox(height: 20),
          SizedBox(
            width: MediaQuery.sizeOf(context).width,
            child: ElevatedButton(onPressed: () {},
                child: Text("Sign up")),
          ),
          SizedBox(height: 32),
          TextButton(onPressed: () {} , child: Text("Forgot password? Click jere.")),

      ],
      ),
    );
  }
}

