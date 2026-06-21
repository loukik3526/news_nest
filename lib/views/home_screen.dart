import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:news_nest/widgets/app_icon_button.dart';
import 'package:news_nest/widgets/custom_bottom_nav.dart';
import 'package:news_nest/widgets/featured_news_card.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/news_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    // Detect theme status to seamlessly alter light/dark color assignments
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final featuredNews = controller.newsList.first;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                          onTap: () {},
                        ),
                        SizedBox(width: 2.w),
                        AppIconButton(
                          icon: Get.isDarkMode ? CupertinoIcons.sun_max : CupertinoIcons.moon,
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
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child:
                  Row(
                    children: List.generate(
                      controller.categories.length,
                          (index) {
                        return Obx(() {
                          bool isSelected = controller.selectedCategory.value == index;

                          Color chipBgColor;
                          Color chipTextColor;
                          Color chipBorderColor;

                          if (isSelected)
                          {
                            chipBgColor = isDarkMode ? Colors.white : const Color(0xFF121212);
                            chipTextColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
                            chipBorderColor = isDarkMode ? Colors.white : const Color(0xFF121212);
                          } else
                          {
                            chipBgColor = Colors.transparent;
                            chipTextColor = isDarkMode ? Colors.white70 : Colors.black87;
                            chipBorderColor = isDarkMode ? Colors.white24 : Colors.grey.shade300;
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
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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
              ),

              SizedBox(height: 3.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: FeaturedNewsCard(
                  title: featuredNews.title,
                  source: featuredNews.source,
                  imageUrl: featuredNews.imageUrl,
                  category: featuredNews.category,
                  readTime: featuredNews.readTime,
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

                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: NewsTile(
                              title: news.title,
                              source: news.source,
                              readTime: news.readTime,
                              imageUrl: news.imageUrl,
                            ),
                          );
                        },
                      ),
              ),






            ],
          ),
        ),
      ),
    );
  }
}