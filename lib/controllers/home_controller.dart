import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class HomeController extends GetxController {
  final NewsService _newsService = NewsService();
  final GetStorage _box = GetStorage();
  final String _storageKey = "saved_news";
  final String _countryKey = "selected_country";
  final String _langKey = "selected_language";

  RxInt selectedCategory = 0.obs;
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  RxString selectedCountry = 'in'.obs;
  RxString selectedLanguage = 'en'.obs;

  RxList<NewsModel> searchResults = <NewsModel>[].obs;
  RxBool isSearching = false.obs;

  int _requestId = 0;

  // Pagination State
  RxInt currentPage = 1.obs;
  RxBool hasMore = true.obs;
  RxBool isLoadingMore = false.obs;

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
    _loadSettings();
    _loadSavedNews();
    fetchNews();
    // Listen for category changes and fetch fresh data
    ever(selectedCategory, (_) => fetchNews());
    
    // Listen for search query changes and trigger API search with debounce
    debounce(searchQuery, (String query) {
      if (query.isNotEmpty) {
        searchApi(query);
      } else {
        searchResults.clear();
      }
    }, time: const Duration(milliseconds: 500));
  }

  void _loadSettings() {
    selectedCountry.value = _box.read(_countryKey) ?? 'in';
    selectedLanguage.value = _box.read(_langKey) ?? 'en';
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

  void updateCountry(String country) {
    selectedCountry.value = country;
    _box.write(_countryKey, country);
    fetchNews();
  }

  void updateLanguage(String language) {
    selectedLanguage.value = language;
    _box.write(_langKey, language);
    fetchNews();
  }

  Future<void> fetchNews() async {
    // Reset pagination on fresh fetch
    final int requestId = ++_requestId;

    currentPage.value = 1;
    hasMore.value = true;
    isLoadingMore.value = false;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final String category = categories[selectedCategory.value];
      final fetchedNews = await _newsService.fetchByCategory(
        category,
        country: selectedCountry.value,
        language: selectedLanguage.value,
        page: currentPage.value,
      );

      if (requestId != _requestId) {
        return;
      }

      newsList.assignAll(fetchedNews);

      if (fetchedNews.length < 10) {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceAll("Exception: ", "");
      print("Error in fetchNews: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreNews() async {
    if (isLoading.value || isLoadingMore.value || !hasMore.value) return;

    isLoadingMore.value = true;
    try {
      final String category = categories[selectedCategory.value];
      final nextPage = currentPage.value + 1;
      final fetchedNews = await _newsService.fetchByCategory(
        category,
        country: selectedCountry.value,
        language: selectedLanguage.value,
        page: nextPage,
      );

      if (fetchedNews.isEmpty) {
        hasMore.value = false;
      } else {
        newsList.addAll(fetchedNews);
        currentPage.value = nextPage;
        if (fetchedNews.length < 10) {
          hasMore.value = false;
        }
      }
    } catch (e) {
      print("Error in loadMoreNews: $e");
      // Optionally handle error for load more specifically
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> searchApi(String query) async {
    final int requestId = ++_requestId;
    isSearching.value = true;
    errorMessage.value = '';

    try {
      final results = await _newsService.searchNews(
        query: query,
        country: selectedCountry.value,
        language: selectedLanguage.value,
      );

      if (requestId != _requestId) return;

      searchResults.assignAll(results);
    } catch (e) {
      if (requestId != _requestId) return;
      print("Search API error: $e");
      // We don't want to show error on Explore screen as clearly as Home, 
      // but we could set errorMessage if needed.
    } finally {
      if (requestId == _requestId) {
        isSearching.value = false;
      }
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
    return searchResults;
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
