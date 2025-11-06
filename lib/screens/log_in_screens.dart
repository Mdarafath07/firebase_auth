import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_notes/screens/home_page.dart';
import 'package:my_notes/screens/sign_up_screens.dart';

class LogInScreens extends StatefulWidget {
  const LogInScreens({super.key});

  @override
  State<LogInScreens> createState() => _LogInScreensState();
}

class _LogInScreensState extends State<LogInScreens> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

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
                  "Log in",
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


                SizedBox(height: 30),
                FilledButton(onPressed: _onTapSubmitButton, child: Text("Login")),
                Text("or",style: TextStyle(
                  fontSize: 20,

                ),),
                TextButton(onPressed: (){
                  _onTapSignInButton();
                }, child: Text("sign in",style: TextStyle(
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
      _loginUser();
    }
  }

  Future<void> _loginUser() async {
    try{
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text,
      );
      _showSnackBar("Account created successfully");
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> HomePage()), (predicate)=>false);
    }on FirebaseAuthException catch(e){
     if(e.code == 'user-not-found'){
       _showSnackBar("No user found for that email");
     }else if(e.code == 'wrong-password'){
       _showSnackBar("Wrong password provided for that user");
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
  void _onTapSignInButton(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpScreens()));
  }
}
