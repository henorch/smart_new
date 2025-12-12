import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:smartnews/component/new_display.dart';
import 'package:smartnews/pages/settings.dart';
import 'package:smartnews/provider/ThemeProvider.dart';
import 'package:smartnews/provider/newprovider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<Themeprovider>(context);
    
    return Consumer<Newprovider>(
      builder: (context, value, child) {
        final newsList = value.news;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Smart News'),
            actions: [
              IconButton(
                onPressed: () {},
                color: Colors.blue,
                icon: const Icon(Icons.circle_notifications_outlined),
              ),
              IconButton(
                onPressed: () {
                  themeProvider.setTheme();
                },
                icon: themeProvider.isDark
                    ? const Icon(Icons.light_mode)
                    : const Icon(Icons.dark_mode),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Settings()));
                },
                icon: const Icon(Icons.settings),
              ),
            ],
          ),

body: SingleChildScrollView(
  child: Column(
    children: [

      newsList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : AnimationLimiter(
              child: ListView.builder(
                shrinkWrap: true, // ← IMPORTANT
                physics: const NeverScrollableScrollPhysics(), // ← IMPORTANT
                itemCount: newsList.length,
                itemBuilder: (context, index) {
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    delay: const Duration(milliseconds: 100),
                    child: SlideAnimation(
                      horizontalOffset: 50.0,
                      duration: const Duration(milliseconds: 500),
                      child: FadeInAnimation(
                        child: ListTile(
                          title: NewDisplay(newtopic: newsList[index]),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    ],
  ),
),

        );
      },
    );
  }
}
