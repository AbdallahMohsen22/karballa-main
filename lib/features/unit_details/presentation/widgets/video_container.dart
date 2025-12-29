import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../../../core/core.dart';

class VideoContainer extends StatefulWidget {
  final String videoUrl;

  const VideoContainer({required this.videoUrl, super.key});

  @override
  State<VideoContainer> createState() => _VideoContainerState();
}

class _VideoContainerState extends State<VideoContainer> {
  String? thumbnail;


  @override
  void initState() {
    super.initState();
    getThumbnail();
  }

  Future<void> getThumbnail() async {
    try {
      final thumb = await VideoThumbnail.thumbnailFile(
        video: widget.videoUrl,
        thumbnailPath: (await getTemporaryDirectory()).path,
        maxWidth: 128,
        quality: 75,
      );
      if (mounted) {
        setState(() {
          thumbnail = thumb;
        });
      }
    } catch (e) {
      debugPrint("Thumbnail generation error: $e");
      if (mounted) {
        setState(() {
          thumbnail = null;
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(unitDetailsVideoPlayerPageRoute,
          arguments: VideoPlayerArgs(videoUrl: widget.videoUrl)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(
              Dimensions.r50,
            ),
          ),
          border: Border.all(
            color: context.customColors.primaryColor,
            width: 10.r,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.all(
            Radius.circular(
              Dimensions.r50,
            ),
          ),
          child: thumbnail != null
              ? Image.file(
            File(thumbnail!),
            height: context.queryHeight * 0.46,
            width: context.queryWidth,
            fit: BoxFit.cover,
          )
              : Container(
            height: context.queryHeight * 0.46,
            width: context.queryWidth,
            color: Colors.grey[300],
            child: const Icon(Icons.videocam, size: 50, color: Colors.white),
          )
        ),
      ),
    );
  }
}
