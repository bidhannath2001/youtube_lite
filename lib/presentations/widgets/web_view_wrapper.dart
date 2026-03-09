import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:youtube_lite/core/constants/app_colors.dart';
import 'package:youtube_lite/presentations/widgets/full_screen_loading_overlay.dart';

class WebViewWrapper extends StatefulWidget {
  const WebViewWrapper({super.key, required this.url, required this.title});
  final String url;
  final String title;

  @override
  State<WebViewWrapper> createState() => _WebViewWrapperState();
}

class _WebViewWrapperState extends State<WebViewWrapper> {
  late final WebViewController _controller;
  final ValueNotifier<bool> _isLoading = ValueNotifier(true);
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setNavigationDelegate(
      NavigationDelegate(
        onPageStarted: (_) => _isLoading.value = true,
        onPageFinished: (_){
          _isLoading.value = false;
          _controller.runJavaScript('''
            var navbar = document.querySelector('ytm-pivot-bar-renderer');
            var header = document.querySelector('ytm-app-header');            
            if(header)
              header.style.display = 'none';
            if(navbar) 
              navbar.style.display = 'none';
             ''');
        }
      )
    )..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isLoading,
      builder: (context, value, child) {
        return FullScreenLoadingOverlay(
          isLoading: value,
          loadingWidget: CircularProgressIndicator(
            color: AppColors.youtubePrimary,
          ),
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back_ios),
              ),
              title: Text(
                widget.title,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            body: WebViewWidget(controller: _controller),
          ),
        );
      },
    );
  }
}
