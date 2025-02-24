import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

import '../../../domain/core/exception/custom_exception.dart';
import '../utils/logger.dart';

@lazySingleton
class ScreenshotService {
  ScreenshotService();
  Future<String> takeScreenshot(RenderRepaintBoundary boundary) async {
    try {
      // Capture image with appropriate pixel ratio
      final image = await boundary.toImage(pixelRatio: 3.0);
      final path = await getPath();

      if (path == null) {
        throw CustomException(errMsg: "Failed to get download directory path.");
      }

      // Convert image to byte array and save the image
      final data = await _convertImageToBytes(image);
      return await _saveImage(data, path);
    } catch (e) {
      Logger.logError(e.toString());
      throw CustomException(errMsg: "Error capturing screenshot ");
    }
  }

  Future<Uint8List> _convertImageToBytes(ui.Image image) async {
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw CustomException(errMsg: "Failed to convert image to byte data.");
    }
    return byteData.buffer.asUint8List();
  }

  Future<String?> getPath() async {
    try {
      final dir = await getDownloadsDirectory();
      return dir?.path;
    } on FileSystemException catch (e) {
      Logger.logError(e.toString());
      throw CustomException(errMsg: e.message);
    } catch (e) {
      Logger.logError(e.toString());
      throw CustomException(errMsg: "Error getting download directory");
    }
  }

  Future<String> _saveImage(Uint8List data, String path) async {
    final filePath =
        '$path/Screenshot_${DateTime.now().microsecondsSinceEpoch}.png';
    await compute(_writeBytesToFile, {'path': filePath, 'data': data});
    return filePath;
  }

  static void _writeBytesToFile(Map<String, dynamic> params) {
    final file = File(params['path'] as String);
    file.writeAsBytesSync(params['data'] as Uint8List);
  }
}
