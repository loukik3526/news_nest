import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_nest/utils/app_colors.dart';
import 'package:sizer/sizer.dart';

class FeaturedNewsCard extends StatelessWidget {

  final String title;
  final String source;
  final String imageUrl;
  final String category;
  final String readTime;

  const FeaturedNewsCard({
    super.key,
    required this.title,
    required this.source,
    required this.imageUrl,
    required this.category,
    required this.readTime,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45.h,
      width: double.infinity,

      child: Stack(
        children: [

          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,

              placeholder: (context, url) => Container(
                color: Colors.grey.shade300,
              ),

              errorWidget: (context, url, error) => const Icon(
                Icons.broken_image,
              ),
            ),
          ),

          // Gradient
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.95),
                ],
              ),
            ),
          ),

          // Text Content
          Positioned(
            left: 5.w,
            right: 5.w,
            bottom: 4.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  category,
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 1.h),

                Text(
                  title,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),

                SizedBox(height: 1.h),

                Row(
                  children: [
                    Text(
                      source,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500
                      ),
                    ),

                    Text(
                      " • ",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    Text(
                      readTime,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),

          Positioned(
            top: 2.h,
            right: 4.w,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.bookmark_border,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),





        ],
      ),
    );
  }
}
