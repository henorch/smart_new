import 'package:hive/hive.dart';
part 'new_model.g.dart';

@HiveType(typeId: 0)
class NewsModel extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String image;

  @HiveField(2)
  final String link;

  @HiveField(3)
  final String pubDate;

  @HiveField(4)
  final String author;


  NewsModel({
    required this.title,
    required this.image,
    required this.link,
    required this.pubDate,
    required this.author,
  });
}
