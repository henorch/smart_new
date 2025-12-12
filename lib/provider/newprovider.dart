import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smartnews/models/new_model.dart';
import 'package:smartnews/services/rss_service.dart';

class Newprovider extends ChangeNotifier {
  final RssService _rssService = RssService();

  /// Default storage for general news
  List<NewsModel> _newsmodel = [];

  List<NewsModel> get news => _newsmodel;

  Newprovider() {
    // Load main news from Hive
    _newsmodel = Hive.isBoxOpen('newmodel')
        ? Hive.box<NewsModel>('newmodel').values.toList()
        : [];

    // Fetch after build
    Future.delayed(Duration.zero, fetchMainNews);
  }

  /// ---------------- GENERAL NEWS ----------------

  /// Load general news from Hive
  void loadNews() {
    if (Hive.isBoxOpen('newmodel')) {
      _newsmodel = Hive.box<NewsModel>('newmodel').values.toList();
      notifyListeners();
    }
  }

  /// Fetch and save main news
  Future<void> fetchMainNews() async {
    try {
      final items = await _rssService.fetchRss(
        "https://www.aljazeera.com/xml/rss/all.xml",
      );

      final newsList = items.map((item) {
        return NewsModel(
          title: item.title ?? "",
          image: item.enclosure?.url ?? "",
          link: item.link ?? "",
          pubDate: item.pubDate?.toString() ?? "",
          author: item.author ?? "",
        );
      }).toList();

      final uniqueNews = {for (var n in newsList) n.link: n}.values.toList();

      // Open main box if not already open
      final box = await _openBox('newmodel');

      box.clear();
      box.addAll(uniqueNews);

      _newsmodel = uniqueNews;
      notifyListeners();
    } catch (e) {
      print("MAIN RSS ERROR: $e");
      notifyListeners();
    }
  }

  /// ---------------- CATEGORY NEWS ----------------

  /// Dynamically open any category box
  Future<Box<NewsModel>> _openBox(String category) async {
    if (!Hive.isBoxOpen(category)) {
      return await Hive.openBox<NewsModel>(category);
    }
    return Hive.box<NewsModel>(category);
  }

  /// Load category news (fetches from RSS and saves to Hive)
 Future<void> loadCategory(String category) async {
  // 1. Open Hive box safely
  final box = await _openBox(category);

  // 2. Fetch news from RSS
  final urls = _rssService.rssCategories[category];
  if (urls == null) return;

  final items = await _rssService.fetchCategory(urls);

  final newsList = items.map((item) {
    return NewsModel(
      title: item.title ?? "",
      image: item.enclosure?.url ?? "",
      link: item.link ?? "",
      pubDate: item.pubDate?.toString() ?? "",
      author: item.author ?? "",
    );
  }).toList();

  // 3. Save unique news to Hive
  final uniqueNews = {for (var n in newsList) n.link: n}.values.toList();

  box.clear();
  box.addAll(uniqueNews);

  // 4. Notify UI
  notifyListeners();
}


  /// Fetch category RSS and save to Hive
  Future<void> fetchAndSaveCategory(String category, List<String> urls) async {
    try {
      final items = await _rssService.fetchCategory(urls);

      final newsList = items.map((item) {
        return NewsModel(
          title: item.title ?? "",
          image: item.enclosure?.url ?? "",
          link: item.link ?? "",
          pubDate: item.pubDate?.toString() ?? "",
          author: item.author ?? "",
        );
      }).toList();

      final uniqueNews = {for (var n in newsList) n.link: n}.values.toList();

      final box = await _openBox(category);

      box.clear();
      box.addAll(uniqueNews);

      notifyListeners();
    } catch (e) {
      print("CATEGORY ERROR ($category) → $e");
      notifyListeners();
    }
  }

  /// Get category news from Hive
/// Get category news synchronously (current Hive box values)
List<NewsModel> getCategoryNewsSync(String category) {
  if (!Hive.isBoxOpen(category)) return [];
  return Hive.box<NewsModel>(category).values.toList();
}

  /// Add a single news item to a category
  Future<void> addCategoryNews(String category, NewsModel news) async {
    final box = await _openBox(category);
    box.add(news);
    notifyListeners();
  }
}
