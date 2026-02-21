import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BookCover extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double? width;
  final double? height;
  final bool showShadow;

  const BookCover({
    super.key,
    required this.imageUrl,
    required this.title,
    this.width,
    this.height,
    this.showShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        boxShadow: showShadow
            ? [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholder();
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return _buildPlaceholder(isLoading: true);
          },
        ),
      ),
    );
  }

  Widget _buildPlaceholder({bool isLoading = false}) {
    // 根据书名生成不同颜色
    final colors = [
      const Color(0xFF667EEA),
      const Color(0xFFFF6B6B),
      const Color(0xFF2ED573),
      const Color(0xFFFFB800),
      const Color(0xFF54A0FF),
      const Color(0xFFF093FB),
      const Color(0xFF4FACFE),
      const Color(0xFFFA8072),
    ];
    final colorIndex = title.hashCode.abs() % colors.length;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors[colorIndex],
            colors[colorIndex].withOpacity(0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: isLoading
          ? const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white60,
          ),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
