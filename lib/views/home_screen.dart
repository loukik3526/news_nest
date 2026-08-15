import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:news_nest/widgets/app_icon_button.dart';
import 'package:news_nest/widgets/featured_news_card.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/news_tile.dart';
import '../widgets/shimmer_widgets.dart';
import 'explore_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      controller.loadMoreNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Detect theme status to seamlessly alter light/dark color assignments
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: const FeaturedNewsCardShimmer(),
                  ),
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Trending",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: const NewsTileShimmer(),
                      );
                    },
                  ),
                ],
              ),
            );
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 50),
                  SizedBox(height: 2.h),
                  Text(controller.errorMessage.value),
                  SizedBox(height: 2.h),
                  ElevatedButton(
                    onPressed: () => controller.fetchNews(),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          if (controller.newsList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inbox, size: 50, color: Colors.grey),
                  SizedBox(height: 2.h),
                  const Text("No news available"),
                ],
              ),
            );
          }

          final featuredNews = controller.newsList.first;

          return RefreshIndicator(
            onRefresh: () async {
              await controller.fetchNews();
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                      vertical: 1.5.h,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "NewsNest",
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Row(
                          children: [
                            AppIconButton(
                              icon: Icons.search,
                              onTap: () {
                                Get.to(() => const ExploreScreen());
                              },
                            ),
                            SizedBox(width: 2.w),
                            AppIconButton(
                              icon: Get.isDarkMode
                                  ? CupertinoIcons.sun_max
                                  : CupertinoIcons.moon,
                              onTap: () {
                                Get.changeThemeMode(
                                  Get.isDarkMode
                                      ? ThemeMode.light
                                      : ThemeMode.dark,
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              controller.categories.length,
                              (index) {
                                return Obx(() {
                                  bool isSelected =
                                      controller.selectedCategory.value == index;

                                  Color chipBgColor;
                                  Color chipTextColor;
                                  Color chipBorderColor;

                                  if (isSelected) {
                                    chipBgColor = isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF121212);
                                    chipTextColor = isDarkMode
                                        ? const Color(0xFF121212)
                                        : Colors.white;
                                    chipBorderColor = isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF121212);
                                  } else {
                                    chipBgColor = Colors.transparent;
                                    chipTextColor = isDarkMode
                                        ? Colors.white70
                                        : Colors.black87;
                                    chipBorderColor = isDarkMode
                                        ? Colors.white24
                                        : Colors.grey.shade300;
                                  }

                                  return Padding(
                                    padding: EdgeInsets.only(right: 3.w),
                                    child: GestureDetector(
                                      onTap: () {
                                        controller.selectedCategory.value = index;
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5.w,
                                          vertical: 1.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: chipBgColor,
                                          borderRadius: BorderRadius.circular(30),
                                          border: Border.all(
                                            color: chipBorderColor,
                                          ),
                                        ),
                                        child: Text(
                                          controller.categories[index],
                                          style: TextStyle(
                                            color: chipTextColor,
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Obx(
                      () => FeaturedNewsCard(
                        news: featuredNews,
                        isSaved: controller.isSaved(featuredNews),
                        onBookmarkTap: () {
                          controller.toggleSave(featuredNews);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Trending",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("See All"),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Obx(
                    () => ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.filteredNews.length,
                      itemBuilder: (context, index) {
                        final news = controller.filteredNews[index];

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
                    ),
                  ),
                  Obx(() {
                    if (controller.isLoadingMore.value) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
