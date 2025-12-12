import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartnews/provider/newprovider.dart';
import 'package:smartnews/models/new_model.dart';
import 'package:url_launcher/url_launcher.dart';

class CategoriesListPage extends StatefulWidget {
  const CategoriesListPage({super.key});

  @override
  State<CategoriesListPage> createState() => _CategoriesListPageState();
}

class _CategoriesListPageState extends State<CategoriesListPage> {
  final List<String> _categories = ['sports', 'politics'];
  final Map<String, Future<List<NewsModel>>> _categoryFutures = {};

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<Newprovider>(context, listen: false);
    _fetchAllCategories(provider);
  }

  void _fetchAllCategories(Newprovider provider) {
    for (var category in _categories) {
      _categoryFutures[category] = _fetchCategoryNews(provider, category);
    }
  }

  Future<List<NewsModel>> _fetchCategoryNews(Newprovider provider, String category) async {
    try {
      await provider.loadCategory(category);
      return provider.getCategoryNewsSync(category);
    } catch (e) {
      debugPrint('Error loading $category: $e');
      return [];
    }
  }

  Future<void> _gotoNews(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the link')),
        );
      }
    }
  }

  Future<void> _refreshCategory(String category) async {
    final provider = Provider.of<Newprovider>(context, listen: false);
    setState(() {
      _categoryFutures[category] = _fetchCategoryNews(provider, category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _categories.length,
      itemBuilder: (context, index) {
        final category = _categories[index];
        return FutureBuilder<List<NewsModel>>(
          future: _categoryFutures[category],
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildCategoryLoading(category);
            } else if (snapshot.hasError) {
              return _buildCategoryError(category);
            }

            final news = snapshot.data ?? [];
            if (news.isEmpty) {
              return _buildCategoryEmpty(category);
            }

            return _buildCategoryNews(category, news);
          },
        );
      },
    );
  }

  Widget _buildCategoryLoading(String category) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.toUpperCase(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildCategoryError(String category) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.toUpperCase(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('Failed to load news. Pull down to retry.'),
        ],
      ),
    );
  }

  Widget _buildCategoryEmpty(String category) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.toUpperCase(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('No news found.'),
        ],
      ),
    );
  }

  Widget _buildCategoryNews(String category, List<NewsModel> news) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(category.toUpperCase(),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () => _refreshCategory(category),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...news.map((item) => ListTile(
                onTap: () => _gotoNews(item.link),
                leading:Icon(Icons.newspaper),
                title: Text(item.title),
                subtitle: Text(item.pubDate),
              )),
          const Divider(),
        ],
      ),
    );
  }
}
