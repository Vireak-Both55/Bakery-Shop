import 'dart:io';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class TImageProviderHelper {
  static Widget buildImage(
    String localPath,
    String networkUrl,
    String username,
  ) {
    if (localPath.isNotEmpty) {
      final file = File(localPath);
      if (file.existsSync()) {
        return Image.file(file, fit: BoxFit.cover, width: 128, height: 128);
      }
    }
    if (networkUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: networkUrl,
        fit: BoxFit.cover,
        width: 128,
        height: 128,
        placeholder: (context, url) =>
            const Center(child: TSpinkitFadingCircle()),
        errorWidget: (context, url, error) => _buildInitial(username),
      );
    }
    return _buildInitial(username);
  }

  static Widget _buildInitial(String username) {
    final initial = username.isNotEmpty ? username[0].toUpperCase() : "U";
    return Center(
      child: Text(
        initial,
        style: const TextStyle(
          fontSize: 32,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget imageBuilder(String localPath, String networkUrl) {
    if (localPath.isNotEmpty) {
      final file = File(localPath);

      if (file.existsSync()) {
        return Image.file(file, fit: BoxFit.cover, width: 128, height: 128);
      }
    }
    if (networkUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: networkUrl,
        fit: BoxFit.cover,
        width: 128,
        height: 128,
        placeholder: (context, url) =>
            const Center(child: TSpinkitFadingCircle()),
        errorWidget: (context, url, error) => _buildFallback(),
      );
    }
    return _buildFallback();
  }

  static Widget _buildFallback() {
    return Container(
      width: 128,
      height: 128,
      color: Colors.grey.shade300,
      child: const Icon(
        Icons.image_not_supported,
        size: 40,
        color: Colors.grey,
      ),
    );
  }
}
