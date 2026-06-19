import 'dart:io';
import 'package:flutter/material.dart';

class ImageViewerWidget extends StatelessWidget {
  final String assetId;
  final String src;
  final String? alt;
  final String? caption;

  const ImageViewerWidget({
    super.key,
    required this.assetId,
    required this.src,
    this.alt,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF252525)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.file(
              File(src),
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: const Color(0xFF1A1A1A),
                  child: const Center(
                    child: Icon(Icons.broken_image, color: Color(0xFF616161), size: 48),
                  ),
                );
              },
            ),
          ),
          if (caption != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                caption!,
                style: const TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF9E9E9E),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
