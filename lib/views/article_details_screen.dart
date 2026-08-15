import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_nest/controllers/home_controller.dart';
import 'package:news_nest/models/news_model.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final NewsModel news;
  const ArticleDetailsScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 40.h,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: news.imageUrl + news.title,
                child: CachedNetworkImage(
                  imageUrl: news.imageUrl,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => const Icon(Icons.broken_image),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  if (news.url.trim().isEmpty) {
                    Get.snackbar(
                      "Error",
                      "Unable to share this article.",
                    );
                    return;
                  }

                  final String message = "${news.title}\n\nRead more:\n${news.url}";

                  SharePlus.instance.share(
                    ShareParams(
                      text: message,
                    ),
                  );
                },
                icon: const Icon(
                  Icons.share_outlined,
                  color: Colors.white,
                ),
              ),
              Obx(() => IconButton(
                    onPressed: () => controller.toggleSave(news),
                    icon: Icon(
                      controller.isSaved(news) ? Icons.bookmark : Icons.bookmark_border,
                      color: Colors.white,
                    ),
                  )),
            ],
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  news.category.toUpperCase(),
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  news.title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    const Icon(Icons.source, size: 16),
                    SizedBox(width: 2.w),
                    Text(
                      news.source,
                      style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Text(
                      news.publishedAt.split('T')[0],
                      style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                    ),
                  ],
                ),
                Divider(height: 4.h),
                if (news.description.isNotEmpty) ...[
                  Text(
                    news.description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 2.h),
                ],
                if (news.content.isNotEmpty)
                  Text(
                    news.content,
                    style: TextStyle(fontSize: 13.sp, height: 1.5),
                  ),
                SizedBox(height: 4.h),
                ElevatedButton(
                  onPressed: () async {
                    if (news.url.trim().isEmpty) {
                      Get.snackbar("Error", "Unable to open article.");
                      return;
                    }

                    final Uri? url = Uri.tryParse(news.url.trim());
                    if (url == null) {
                      Get.snackbar("Error", "Unable to open article.");
                      return;
                    }

                    try {
                      final launched = await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );

                      if (!launched) {
                        Get.snackbar("Error", "Unable to open article.");
                      }
                    } catch (e) {
                      Get.snackbar("Error", "Unable to open article.");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 6.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Read Full Article"),
                ),
                SizedBox(height: 4.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
