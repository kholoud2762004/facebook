import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  final bool isCreate;
  final String image;
  final String name;

  const StoryItem({
    super.key,
    required this.isCreate,
    required this.image,
    this.name = '',
  });

  @override
  Widget build(BuildContext context) {
    if (isCreate) {
      return Container(
        width: 110,
        height: 190,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    // باقي الستوريز عادي
    return Container(
      width: 110,
      height: 190,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 8,
            left: 8,
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}