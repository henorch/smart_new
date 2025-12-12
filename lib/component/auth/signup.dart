import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smartnews/component/bottomnavigator.dart';
import 'package:smartnews/component/textinput.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  final TextEditingController _usercontroller = TextEditingController();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  final TextEditingController _confirmpasswordcontroller = TextEditingController();


  @override
  void dispose(){
    super.dispose();
    _usercontroller.dispose();
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    _confirmpasswordcontroller.dispose();
  }

  Future<void> signup() async {
  String username = _emailcontroller.text.trim();
  String email = _emailcontroller.text.trim();
  String password = _passwordcontroller.text.trim();
  String confirmpass = _confirmpasswordcontroller.text.trim();

  if (username.isEmpty || email.isEmpty || password.isEmpty || confirmpass.isEmpty) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Up Error"),
        content: const Text("All fields are required"),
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

  if (password != confirmpass) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Password Error"),
        content: const Text("Passwords do not match"),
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
   UserCredential userCredential =  await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

  await userCredential.user!.updateDisplayName(username);
  await userCredential.user!.reload();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BottomNavigator()),
    );

  } on FirebaseAuthException catch (e) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Signup Failed"),
        content: Text(e.message ?? "Signup failed"),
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
    double widthscreen = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 20),
              child: FractionallySizedBox(
                widthFactor: widthscreen > 500 ? 0.50 : 1.0,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Welcome", style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold
                    ),),
                    Text("Please Login or Register for our AI to start recommending your favorite news or simply press the button below to chat with Matomi our news Agent"),
                  SizedBox(height: 20,),

                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Username:", style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold
                      ),)),
                   
                    Textinput(
                      fieldcontroller: _usercontroller,
                      obsstate: false,
                      hinttext: "username",
                      fieldIcon: Icon(Icons.person),
                    ),
                
                  SizedBox(
                    height: 5,
                  ),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Email:", style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold
                      ),)),
                   
                    Textinput(
                      fieldcontroller: _emailcontroller,
                      obsstate: false,
                      hinttext: "email",
                      fieldIcon: Icon(Icons.mail),
                    ),
                
                  SizedBox(
                    height: 5,
                  ),
                      Align(
                      alignment: Alignment.centerLeft,
                      child:Text("Password:", style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold
                      ),)),
                  
                    Textinput(
                      fieldcontroller: _passwordcontroller,
                      obsstate: true,
                      hinttext: "password",
                      fieldIcon: Icon(Icons.lock),
                    ),
                       SizedBox(
                    height: 5,
                  ),
                      Align(
                      alignment: Alignment.centerLeft,
                      child:Text("Confirm Password:", style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold
                      ),)),
                  
                    Textinput(
                      fieldcontroller: _confirmpasswordcontroller,
                      obsstate: true,
                      hinttext: "confrim password",
                      fieldIcon: Icon(Icons.lock),
                    ),
                            
                    
                            
                    ElevatedButton(
                      style: ButtonStyle(
                      ),
                      onPressed: () async{
                        await signup();
                      }, 
                    child: Text("Sign up")),
                            
                    Text("------------------ or ----------------------"),
                            
                    ElevatedButton(onPressed: (){
                            
                    },
                     child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                        Icon(Icons.mail, color: Colors.red,),
                        SizedBox(width: 10,),
                         Text("Sign up With Google",
                         style: TextStyle(color: Colors.red),),
                       ],
                     )),
                     ElevatedButton(onPressed: (){
                            
                    },
                     child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                        Icon(Icons.facebook, color: Colors.blue,), 
                        SizedBox(width: 10,),
                         Text("Faccebook", style: TextStyle(color: Colors.blue),),
                       ],
                     )),
                     SizedBox(height: 10,),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("not a member?"),
                        SizedBox(width: 5,),
                        GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Text("Click to sig in", style: TextStyle(fontWeight: FontWeight.bold),))
                      ],
                     )
                  ],
                ),
              ),
            ),
          ),
        )
      ),
    );
  }
}