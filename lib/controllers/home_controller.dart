import 'package:get/get.dart';
import '../models/news_model.dart';

class HomeController extends GetxController {

  RxInt selectedCategory = 0.obs;

  final categories = [
    "For You",
    "World News",
    "Technology",
    "Sports",
    "Business",
  ];

  final List<NewsModel> newsList = [

    NewsModel(
      title: "AI Beats Human Benchmarks",
      source: "TechCrunch",
      imageUrl: "https://picsum.photos/300",
      readTime: "4 min read",
      category: "Technology",
    ),

    NewsModel(
      title: "NASA Announces New Mission",
      source: "Space News",
      imageUrl: "https://picsum.photos/301",
      readTime: "6 min read",
      category: "Science",
    ),

    NewsModel(
      title: "Apple Reveals New AI Features",
      source: "The Verge",
      imageUrl: "https://picsum.photos/302",
      readTime: "5 min read",
      category: "Technology",
    ),

    NewsModel(
      title: "India Wins T20 Series",
      source: "ESPN",
      imageUrl: "https://picsum.photos/303",
      readTime: "3 min read",
      category: "Sports",
    ),

    NewsModel(
      title: "Stock Markets Rally",
      source: "Bloomberg",
      imageUrl: "https://picsum.photos/304",
      readTime: "5 min read",
      category: "Business",
    ),
  ];

  List<NewsModel> get filteredNews {

    if (selectedCategory.value == 0) {
      return newsList;
    }

    String selected =
    categories[selectedCategory.value];

    return newsList.where(
          (news) => news.category == selected,
    ).toList();
  }

  final RxList<NewsModel> savedNews =
      <NewsModel>[].obs;
}