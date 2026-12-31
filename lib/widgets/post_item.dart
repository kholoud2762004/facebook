import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/styles.dart';

class PostItem extends StatelessWidget {
  final String name;
  final String date;
  final String avatar;
  final String text;
  final String image;
  final bool isLiked;

  const PostItem({super.key, required this.name, required this.date, required this.avatar, required this.text, required this.image, this.isLiked = false});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Divider(thickness: 8, color: AppColors.lightGray),
      Padding(padding: const EdgeInsets.all(16), child: Row(children: [CircleAvatar(backgroundImage: AssetImage(avatar)), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: AppStyles.titleMedium), Text(date, style: const TextStyle(color: AppColors.gray, fontSize: 13))])), const Icon(Icons.more_horiz)])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(text, style: const TextStyle(fontSize: 16))),
      const SizedBox(height: 12),
      Image.asset(image, width: double.infinity, height: 300, fit: BoxFit.cover),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Row(children: [Icon(Icons.thumb_up, color: isLiked ? AppColors.blue : AppColors.gray, size: 18), const SizedBox(width: 4), const Text('120')]), const Text('45 Comments • 10 Shares', style: TextStyle(color: AppColors.gray))])),
      const Divider(height: 1),
      const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [Row(children: [Icon(Icons.thumb_up_alt_outlined, color: AppColors.gray), SizedBox(width: 4), Text('Like')]), Row(children: [Icon(Icons.comment_outlined, color: AppColors.gray), SizedBox(width: 4), Text('Comment')]), Row(children: [Icon(Icons.share_outlined, color: AppColors.gray), SizedBox(width: 4), Text('Share')]), Icon(Icons.bookmark_border, color: AppColors.gray)])),
    ]);
  }
}