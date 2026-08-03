import 'package:flutter/material.dart';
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

              // Trending Searches
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Trending Searches",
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
                child: Wrap(
                  spacing: 2.w,
                  runSpacing: 1.h,
                  children: const [
                    Chip(label: Text("AI")),
                    Chip(label: Text("Technology")),
                    Chip(label: Text("Sports")),
                    Chip(label: Text("Business")),
                  ],
                ),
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
              Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.searchedNews.length,
                  itemBuilder: (context, index) {
                    final news = controller.searchedNews[index];

                    return Obx( () =>
                       Padding(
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

              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}