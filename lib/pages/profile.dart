import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smartnews/component/auth/login.dart';


class RecentDisplay extends StatelessWidget {
  final String title;
  final String image;
  final String subtitle;
  const RecentDisplay({super.key, 
    required this.title, 
    required this.image, 
    required this.subtitle
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.0),
      width: 300,
      height: 80,
      child: Card(
        elevation: 2.0,
        child: Row(
          children: [
            SizedBox(
              width: 30.0,
              height: 30.0,
              child: Image.asset(title),
            ),
            SizedBox(
              width: 10.0,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                Text(subtitle)
              ],
            )
          ],
        ),
      ),
    );
  }
}




class NotLogin extends StatelessWidget {
  const NotLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            CircleAvatar(
              radius: 50.0,
              backgroundImage: AssetImage("assets/images/icon.png"),
            ),

            SizedBox(height: 16),

            Text(
              "Welcome",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Please login or register to enable AI News Recommendations.\n"
              "You can also press the button below to chat with Matomi, our News Agent.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Login()),
                );
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}

class LoggedIn extends StatefulWidget {
  const LoggedIn({super.key});

  @override
  State<LoggedIn> createState() => _LoggedInState();
}



class _LoggedInState extends State<LoggedIn> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "AI-based news recommendations are active.\nTap the chat button to talk with Matomi.",
          ),
          duration: Duration(seconds: 4),
        ),
      );
    });
  }



  @override
  Widget build(BuildContext context) {
    String? email = FirebaseAuth.instance.currentUser?.email;

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            CircleAvatar(
              radius: 50.0,
              backgroundImage: AssetImage("assets/images/icon.png"),
            ),

            SizedBox(height: 16),

            Text(
              "Welcome",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              email ?? "",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),
            Text("Your recent news",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20
            ),),
          RecentDisplay(title: "The federal ministry is lively", subtitle: "The wonder of life is essentiaol", image: "assets/images/icon.png"),
            
          

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add your chat feature here
        },
        child: Icon(Icons.chat),
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return FirebaseAuth.instance.currentUser == null
        ? NotLogin()
        : LoggedIn();
  }
}
