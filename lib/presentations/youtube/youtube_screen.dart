import 'package:flutter/material.dart';
import 'package:youtube_lite/presentations/widgets/web_view_wrapper.dart';

class YoutubeScreen extends StatefulWidget {
  const YoutubeScreen({super.key, required this.title, required this.url});
  final String title;
  final String url;

  @override
  State<YoutubeScreen> createState() => _YoutubeScreenState();
}

class _YoutubeScreenState extends State<YoutubeScreen> {
  @override
  Widget build(BuildContext context) {
    return  WebViewWrapper(
      url: widget.url,
      title: widget.title,
    );
  }
}
