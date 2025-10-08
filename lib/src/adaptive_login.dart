// ...existing code...
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'youtube_api_auth.dart';

typedef LoginCallback = void Function(YouTubeApiAuth api);

class AdaptiveLogin extends StatelessWidget {
  const AdaptiveLogin({
    required this.loginButtonChild,
    required this.onlogin,
    super.key,
  });

  final Widget loginButtonChild;
  final LoginCallback onlogin;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              onlogin(context.read<YouTubeApiAuth>());
            },
            child: loginButtonChild,
          ),
        ],
      ),
    );
  }
}

