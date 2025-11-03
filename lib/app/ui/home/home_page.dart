import 'package:ffmpeg_app/app/core/ffmpeg.dart';
import 'package:ffmpeg_app/more_libs/setting_v3.0.0/setting.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Setting.instance.appName)),
      body: Placeholder(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            final res = await FFmpeg.instance.getVersion();
            print(res);
          } catch (e) {
            debugPrint(e.toString());
          }
        },
      ),
    );
  }
}
