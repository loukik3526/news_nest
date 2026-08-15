import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:news_nest/controllers/home_controller.dart';
import 'package:news_nest/widgets/news_tile.dart';
import 'article_details_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 5.w,
            vertical: 2.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Saved Articles",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 3.h),

              Expanded(
                child: Obx(() {
                  if (controller.savedNews.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(
                            Icons.bookmark_border,
                            size: 60,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 2.h),

                          Text(
                            "No saved articles yet",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.savedNews.length,
                    itemBuilder: (context, index) {
                      final news = controller.savedNews[index];
                      return GestureDetector(
                        onTap: () => Get.to(() => ArticleDetailsScreen(news: news)),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 2.h),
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
              ),

            ],
          ),
        ),
      ),
    );
  }
}
