import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'log_in_screens.dart';

class SignUpScreens extends StatefulWidget {
  const SignUpScreens({super.key});

  @override
  State<SignUpScreens> createState() => _SignUpScreensState();
}

class _SignUpScreensState extends State<SignUpScreens> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _confirmPasswordTEController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Form(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _emailTEController,
                  decoration: InputDecoration(
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _passwordTEController,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Enter a valid password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _confirmPasswordTEController,
                  decoration: InputDecoration(
                    hintText: "Confirm Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Enter a valid confirm password";
                    } else if (value != _passwordTEController.text) {
                      return "Password does not match";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                FilledButton(onPressed: _onTapSubmitButton, child: Text("Sign up")),
                Text("or",style: TextStyle(
                  fontSize: 20,

                ),),
                TextButton(onPressed: (){
                  _onTapLoginButton();
                }, child: Text("login",style: TextStyle(
                  fontSize: 15,
                  color: Colors.purple,
                ),))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    if (_formKey.currentState!.validate()) {
      _createNewUser();
    }
  }

  Future<void> _createNewUser() async {
    try{
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text,
      );
      _showSnackBar("Account created successfully");
    }on FirebaseAuthException catch(e){
      if (e.code == 'weak-password') {
        _showSnackBar("The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        _showSnackBar("The account already exists for that email.");
      }else{
        _showSnackBar("Something went wrong");
      }

    }catch(e){
      _showSnackBar(e.toString());
    }

  }
  void _showSnackBar(String message){
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
  void _onTapLoginButton(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> LogInScreens()));
  }
}
