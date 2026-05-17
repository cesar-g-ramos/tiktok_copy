import 'package:app_tiktok_copy/domain/entites/video_post.dart';

class LocalVideoModel {
  final String name;
  final String videoUrl;
  final int likes;
  final int views;

  LocalVideoModel({
    required this.name, 
    required this.videoUrl, 
    required this.likes, 
    required this.views
  });

// constructor con nombre
  factory LocalVideoModel.fromJson(Map<String, dynamic> json) => LocalVideoModel(
    name: json['name'] ?? 'no name',
    videoUrl:json['videoUrl'], 
    likes: json['likes'] ?? 0, 
    views: json['views'] ?? 0
    );

  VideosPost toVideoPostEntity() => VideosPost(
      caption: name,
      videoUrl: videoUrl,
      likes: likes,
      views: views
  );


    /*VideoPost toVideoPostEntity () => VideoPost(
      caption: name,
      videoUrl: videoUrl,
      likes: likes,
      views: views
     );*/



}