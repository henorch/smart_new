import 'package:http/http.dart' as http;
import 'package:webfeed/domain/rss_feed.dart';
import 'package:webfeed/domain/rss_item.dart';

class RssService {
  /// Fetch a single RSS feed
  Future<List<RssItem>> fetchRss(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final rssFeed = RssFeed.parse(response.body);
      return rssFeed.items ?? [];
    } else {
      throw Exception("Unable to fetch: $url");
    }
  }

  /// RSS categories and their URLs
  final rssCategories = {
    "politics": [
      "https://punchng.com/topics/politics/feed/",
      "https://www.vanguardngr.com/category/politics/feed/",
    ],
    "sports": [
      "https://www.skysports.com/rss/12040",
      "https://www.espn.com/espn/rss/news",
    ],
  };

  /// Fetch using category key
  Future<List<RssItem>> fetchByKey(String key) {
    final urls = rssCategories[key];
    if (urls == null) throw Exception("Category not found: $key");
    return fetchCategory(urls);
  }

  /// Fetch multiple RSS feeds inside a category
  Future<List<RssItem>> fetchCategory(List<String> urls) async {
    final List<List<RssItem>> results = [];

    for (var url in urls) {
      try {
        final items = await fetchRss(url);
        results.add(items);
      } catch (e) {
        print("Failed to fetch $url: $e");
      }
    }

    // Merge
    var allItems = results.expand((i) => i).toList();

    // Sort by pubDate (descending)
    allItems.sort((a, b) {
      final dateA = DateTime.tryParse(a.pubDate?.toString() ?? "") ?? DateTime.utc(2000);
      final dateB = DateTime.tryParse(b.pubDate?.toString() ?? "") ?? DateTime.utc(2000);
      return dateB.compareTo(dateA);
    });

    return allItems;
  }
}
