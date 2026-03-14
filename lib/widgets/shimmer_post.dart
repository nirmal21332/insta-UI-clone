// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'shimmer_block.dart';

class ShimmerPost extends StatelessWidget {
  const ShimmerPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      // ignore: prefer_const_constructors
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Row(
              children: [
                ShimmerBlock(width: 40, height: 40, isCircle: true),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBlock(width: 120, height: 12),
                    SizedBox(height: 4),
                    ShimmerBlock(width: 80, height: 10),
                  ],
                ),
              ],
            ),
          ),
          // Image
          const ShimmerBlock(width: double.infinity, height: 400),
          // Actions
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Row(
              children: [
                ShimmerBlock(width: 24, height: 24),
                SizedBox(width: 16),
                ShimmerBlock(width: 24, height: 24),
                SizedBox(width: 16),
                ShimmerBlock(width: 24, height: 24),
              ],
            ),
          ),
          // Caption
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBlock(width: 100, height: 12),
                SizedBox(height: 8),
                ShimmerBlock(width: double.infinity, height: 10),
                SizedBox(height: 4),
                ShimmerBlock(width: 200, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
