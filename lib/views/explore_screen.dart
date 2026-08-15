import 'package:flutter/material.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:news_nest/widgets/shimmer_widgets.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/news_tile.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final HomeController controller = Get.find<HomeController>();
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: controller.searchQuery.value);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchUpdate(String value) {
    controller.searchQuery.value = value;
    if (_searchController.text != value) {
      _searchController.text = value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Search Bar
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                  vertical: 2.5.h,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    controller.searchQuery.value = value;
                  },
                  decoration: InputDecoration(
                    hintText: "Search news...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Quick Searches
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Quick Searches",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 1.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Obx(() {
                  final List<String> trendingTags = [
                    "AI",
                    "Technology",
                    "Sports",
                    "Business",
                  ];
                  return Wrap(
                    spacing: 2.w,
                    runSpacing: 1.h,
                    children: trendingTags.map((tag) {
                      bool isSelected = controller.searchQuery.value == tag;
                      return GestureDetector(
                        onTap: () {
                          _searchController.text = tag;
                          controller.searchQuery.value = tag;
                        },
                        child: Chip(
                          avatar: Icon(
                            Icons.search,
                            size: 14.sp,
                            color: isSelected ? Colors.white : AppColors.lightTextSecondary,
                          ),
                          label: Text(
                            tag,
                            style: TextStyle(
                              color: isSelected ? Colors.white : AppColors.lightTextPrimary,
                              fontSize: 14.sp,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          backgroundColor: isSelected ? AppColors.primaryBlue : Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          side: BorderSide(
                            color: isSelected ? AppColors.primaryBlue : Colors.grey.shade300,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 0.w),
                          labelPadding: EdgeInsets.only(right: 2.w),
                        ),
                      );
                    }).toList(),
                  );
                }),
              ),

              SizedBox(height: 3.h),

              // Latest Articles
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Latest Articles",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              // Articles
              Obx(() {
                if (controller.isSearching.value) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: const NewsTileShimmer(),
                      );
                    },
                  );
                }

                if (controller.searchedNews.isEmpty &&
                    controller.searchQuery.isNotEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.h),
                      child: Text(
                        "No results found for \"${controller.searchQuery.value}\"",
                        style: TextStyle(
                          color: AppColors.lightTextSecondary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.searchedNews.length,
                  itemBuilder: (context, index) {
                    final news = controller.searchedNews[index];
                    return Obx(
                          () => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: NewsTile(
                          news: news,
                          isSaved: controller.isSaved(news),
                          onBookmarkTap: () => controller.toggleSave(news),
                        ),
                      ),
                    );
                  },
                );
              }),

              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}
