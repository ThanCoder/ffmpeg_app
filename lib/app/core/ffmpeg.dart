import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FFmpeg {
  static final FFmpeg instance = FFmpeg._();
  FFmpeg._();
  factory FFmpeg() => instance;

  late String execPath;

  Future<void> init({required Directory saveDir}) async {
    try {
      final exceFile = File('${saveDir.path}/ffmpeg');
      if (!exceFile.existsSync()) {
        final data = await rootBundle.load('assets/ffmpeg/linux-x64/ffmpeg');
        await exceFile.writeAsBytes(data.buffer.asUint8List());

        // Linux မှာ executable permission
        await Process.run('chmod', ['+x', exceFile.path]);
      }
      execPath = exceFile.path;
    } catch (e) {
      debugPrint('[FFmpeg:init]: ${e.toString()}');
    }
  }

  Future<String> getVersion() async {
    try {
      final res = await getCommand(['-version']);
      return res.stdout.toString();
    } catch (e) {
      return e.toString();
    }
  }

  Future<ProcessResult> getCommand(List<String> args) async {
    final res = await Process.run(execPath, args);
    return res;
  }
}
