import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_nest/models/news_model.dart';
import 'package:news_nest/views/article_details_screen.dart';
import 'package:sizer/sizer.dart';

class NewsTile extends StatelessWidget {
  final NewsModel news;
  final bool isSaved;
  final VoidCallback onBookmarkTap;

  const NewsTile({
    super.key,
    required this.news,
    required this.isSaved,
    required this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => ArticleDetailsScreen(news: news)),
      child: Container(
        margin: EdgeInsets.only(bottom: 2.h),
        child: Row(
          children: [
            Hero(
              tag: news.imageUrl + news.title,
              child: Container(
                width: 28.w,
                height: 12.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(news.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    news.source,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    news.readTime,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onBookmarkTap,
              child: Icon(
                isSaved ? Icons.bookmark : Icons.bookmark_border,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
