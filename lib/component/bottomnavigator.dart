import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smartnews/component/auth/login.dart';
import 'package:smartnews/pages/category.dart';
import 'package:smartnews/pages/homepage.dart';
import 'package:smartnews/pages/profile.dart';



class OptionDisplay extends StatelessWidget {
  const OptionDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(), 
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
           return Center(child: CircularProgressIndicator());
          }
          if(snapshot.data != null){
            return const Profile();
          }
          return const Login();
        })
    );
  }
}


class BottomNavigator extends StatefulWidget {
  const BottomNavigator({super.key});

  @override
  State<BottomNavigator> createState() => _BottomNavigatorState();
}

class _BottomNavigatorState extends State<BottomNavigator> {
  int _currentIndex = 0; // State variable to track selected tab

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      Homepage(),
      CategoriesListPage(),
      OptionDisplay()
    ];

    return Scaffold(

      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Update selected index
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "for you",
          ),
        ],
      ),
    );
  }
}
