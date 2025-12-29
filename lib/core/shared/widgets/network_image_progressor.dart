import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core.dart';

class NetworkImageProgress extends StatelessWidget {
  final DownloadProgress downloadProgress;

  const NetworkImageProgress({required this.downloadProgress, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.secondaryDarkBlue,
        value: downloadProgress.progress,
      ),
    );
  }
}
