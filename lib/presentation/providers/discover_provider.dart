import 'package:app_tiktok_copy/domain/entites/video_post.dart';
import 'package:app_tiktok_copy/infraestructure/models/local_video_model.dart';
import 'package:app_tiktok_copy/shared/data/local_video_post.dart';
import 'package:flutter/material.dart';


class DiscoverProvider extends ChangeNotifier{

  bool initialLoading = true;
  List<VideosPost> videos = [];

  Future<void> loadNexPage() async{

    final  List<VideosPost> newVideos = videoPosts.map(
      (video) => LocalVideoModel.fromJson(video).toVideoPostEntity()
    ).toList();

    videos.addAll(newVideos);
    initialLoading = false;

    notifyListeners();

  }
}