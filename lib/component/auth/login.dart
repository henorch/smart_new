import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smartnews/component/bottomnavigator.dart';
import 'package:smartnews/component/textinput.dart';
import 'package:smartnews/pages/onboarding.dart';

class Login extends StatefulWidget {

  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();

  @override
  void dispose(){
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

 Future<void> login() async {
  String email = _emailcontroller.text.trim();
  String password = _passwordcontroller.text.trim();

  if (email.isEmpty || password.isEmpty) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Login Error"),
        content: const Text(
          "Email or password cannot be empty",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
    return;
  }

  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // ✅ SUCCESS MESSAGE AFTER LOGIN
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Login successful"),
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => BottomNavigator()),
    );

  } on FirebaseAuthException catch (e) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Login Failed"),
        content: Text(e.message ?? "Invalid login credentials"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }
}



  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Welcome",
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
        
                  const SizedBox(height: 8),
        
                  const Text(
                    "Please Login or Register for our AI to start recommending your favorite news or simply press the button below to chat with Matomi our news Agent",
                    textAlign: TextAlign.center,
                  ),
        
                  const SizedBox(height: 20),
        
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Username:",
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
        
                  Textinput(
                    fieldcontroller: _emailcontroller,
                    obsstate: false,
                    hinttext: "username",
                    fieldIcon: const Icon(Icons.person),
                  ),
        
                  const SizedBox(height: 5),
        
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Password:",
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        
        Textinput(
          fieldcontroller: _passwordcontroller,
          obsstate: true,
          hinttext: "password",
          fieldIcon: Icon(Icons.lock),
        ),
        
                  const SizedBox(height: 20),
        
                  /// SIGN IN BUTTON
                  ElevatedButton(
                    onPressed: () async {
                      await login();
                    },
                    child: const Text("Sign in"),
                  ),
        
                  const SizedBox(height: 10),
        
                  const Text("------------------ or ----------------------"),
        
                  const SizedBox(height: 10),
        
                  ElevatedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.mail, color: Colors.red),
                        SizedBox(width: 10),
                        Text("Sign in With Google",
                            style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
        
                  ElevatedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.facebook, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("Facebook", style: TextStyle(color: Colors.blue)),
                      ],
                    ),
                  ),
        
                  const SizedBox(height: 10),
        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Not a member?"),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Onboarding()),
                          );
                        },
                        child: const Text(
                          "Click to sign up",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
