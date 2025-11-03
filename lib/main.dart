import 'dart:io';

import 'package:ffmpeg_app/app/core/ffmpeg.dart';
import 'package:ffmpeg_app/app/my_app.dart';
import 'package:ffmpeg_app/more_libs/setting_v3.0.0/core/path_util.dart';
import 'package:ffmpeg_app/more_libs/setting_v3.0.0/setting.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Setting.instance.initSetting(
    appName: 'FFMpeg App',
    packageName: 'ffmpeg_app',
  );

  await FFmpeg.instance.init(saveDir: Directory(PathUtil.getLibaryPath()));

  runApp(const MyApp());
}
