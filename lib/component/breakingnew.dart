import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class BreakingNews extends StatelessWidget {
  const BreakingNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        height: 180, // fixed height avoids layout issues
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image section
              SizedBox(
                height: 120,
                width: double.infinity,
                child: Image.asset(
                  "assets/images/icon.png",
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 10),

              // BREAKING + scrolling text
             Row(
  children: [
    const Text(
      "BREAKING: ",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.yellow,
        backgroundColor: Colors.red
      ),
    ),
    const SizedBox(width: 5),
    // Fixed height wrapper for Marquee
    Expanded(
      child: SizedBox(
        height: 20, // <--- crucial, must be fixed height
        child: Marquee(
          text:
              "The federal government announces release..",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          velocity: 30.0,
          blankSpace: 50.0,
          startPadding: 10,
          pauseAfterRound: const Duration(seconds: 1),
        ),
      ),
    ),
  ],
),

            ],
          ),
        ),
      ),
    );
  }
}
