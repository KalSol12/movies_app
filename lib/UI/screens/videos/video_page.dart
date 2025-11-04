import 'package:flutter/material.dart';
 import 
'package:flutter_riverpod/flutter_riverpod.dart';
 import 'package:pod_player/pod_player.dart';
 class VideoPage extends ConsumerStatefulWidget {
 final String movieVideo;
 const VideoPage(this.movieVideo, {super.key});
 @override
 ConsumerState<VideoPage> createState() => 
_VideoPageState();
 }
 class _VideoPageState extends 
ConsumerState<VideoPage> {
 late final PodPlayerController 
podPlayerController;
 @override
 Widget build(BuildContext context) {
 return Placeholder();
 }
}