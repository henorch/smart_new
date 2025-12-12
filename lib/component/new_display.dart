import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smartnews/models/new_model.dart';
import 'package:url_launcher/url_launcher.dart';

class NewDisplay extends StatelessWidget {
  final NewsModel newtopic;
  const NewDisplay({super.key, required this.newtopic});

  Future<void> addRecentNews(String userId, Map<String, dynamic> newsItem) async {
  final userRef = FirebaseFirestore.instance.collection('users').doc(userId);

  await FirebaseFirestore.instance.runTransaction((transaction) async {
    final snapshot = await transaction.get(userRef);

    List recentReads = [];

    if (snapshot.exists && snapshot.data()!.containsKey('recent_reads')) {
      recentReads = List.from(snapshot['recent_reads']);
    }

    // Remove old duplicate if it exists
    recentReads.removeWhere((item) => item['url'] == newsItem['url']);

    // Add new item to the top
    recentReads.insert(0, newsItem);

    // Limit list to 10 items
    if (recentReads.length > 10) {
      recentReads = recentReads.sublist(0, 10);
    }

    // Update Firestore
    transaction.set(userRef, {
      'recent_reads': recentReads,
    }, SetOptions(merge: true));
  });
}

  Future<void> gotoNews(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {

    String userId = FirebaseAuth.instance.currentUser!.uid;

    
    Map<String, dynamic> newsItem = {
      'title': newtopic.title,
      'url': newtopic.link,
      'image': newtopic.image,
      'publishedAt': newtopic.pubDate,
      'savedAt': DateTime.now().toIso8601String(),
    };


    return GestureDetector(
      onTap: () {
        gotoNews(newtopic.link);
        addRecentNews(userId, newsItem);
      },
      child: Container(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                newtopic.image.isNotEmpty
                    ? Image.network(
                        newtopic.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                    : Icon(Icons.article),
                SizedBox(width: 8),
                Flexible(
                  child: Text(
                    newtopic.title,
                    softWrap: true,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Icon(Icons.arrow_right),
              ],
            ),
            SizedBox(height: 4),
            Text(
              newtopic.pubDate,
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
            ),
            Divider()
          ],
        ),
      ),
    );
  }
}
