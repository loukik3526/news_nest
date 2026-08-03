import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class HomeController extends GetxController {
  final NewsService _newsService = NewsService();
  final GetStorage _box = GetStorage();
  final String _storageKey = "saved_news";

  RxInt selectedCategory = 0.obs;
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final categories = [
    "For You",
    "World News",
    "Technology",
    "Sports",
    "Business",
  ];

  final RxList<NewsModel> savedNews = <NewsModel>[].obs;
  final RxList<NewsModel> newsList = <NewsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedNews();
    fetchNews();
    // Listen for category changes and fetch fresh data
    ever(selectedCategory, (_) => fetchNews());
  }

  void _loadSavedNews() {
    List? storedNews = _box.read<List>(_storageKey);
    if (storedNews != null) {
      savedNews.assignAll(
        storedNews.map((json) => NewsModel.fromJson(json)).toList(),
      );
    }
  }

  void _persistSavedNews() {
    _box.write(_storageKey, savedNews.map((news) => news.toJson()).toList());
  }

  Future<void> fetchNews() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final String category = categories[selectedCategory.value];
      final fetchedNews = await _newsService.fetchByCategory(category);
      newsList.assignAll(fetchedNews);
    } catch (e) {
      errorMessage.value = e.toString().replaceAll("Exception: ", "");
      print("Error in fetchNews: $e");
    } finally {
      isLoading.value = false;
    }
  }

  bool isSaved(NewsModel news) {
    return savedNews.any((element) => element.url == news.url);
  }

  List<NewsModel> get filteredNews {
    // Since we fetch by category from the API, newsList already contains the filtered news.
    return newsList;
  }

  List<NewsModel> get searchedNews {
    if (searchQuery.value.isEmpty) {
      return newsList;
    }
    return newsList.where((news) {
      return news.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          news.source.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void toggleSave(NewsModel news) {
    if (isSaved(news)) {
      savedNews.removeWhere((element) => element.url == news.url);
    } else {
      savedNews.add(news);
    }
    _persistSavedNews();
  }
}
