import 'package:flutter/material.dart';
import 'package:quickcash/login_view.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  signup(context) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passController.text,
          );
      Navigator.push(context, MaterialPageRoute(builder: (_) => LoginView()));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff662AB2),
      resizeToAvoidBottomInset:
          true, // ensures scaffold resizes on keyboard open
      body: Column(
        children: [
          Container(height: 150),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xffFFFFFF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: SingleChildScrollView(
                // Make content scrollable on keyboard open
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row with logo and "QuickCash"
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.monetization_on,
                            size: 40,
                            color: Color(0xFF6C2DC7),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "QuickCash",
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 80),

                      Text(
                        "Signup",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 30),

                      Text(
                        "Email",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: "Email",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xffAEB3BF)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xff662AB2),
                              width: 2,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        "Password",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      TextField(
                        obscureText: true,
                        controller: passController,
                        decoration: InputDecoration(
                          hintText: "Password",
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xffAEB3BF)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xff662AB2),
                              width: 2,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 80),

                      Center(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xffFFFFFF),
                            backgroundColor: Color(0xff662AB2),
                            padding: EdgeInsets.symmetric(
                              horizontal: 110,
                              vertical: 15,
                            ),
                          ),
                          onPressed: () {
                            signup(context);
                          },
                          child: Text(
                            "Signup",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
