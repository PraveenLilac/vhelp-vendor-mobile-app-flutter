
import 'package:flutter/material.dart';
import 'package:flutter_dropdown_alert/model/data_alert.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import '../theme/colors.dart';
import '../utils/alert_dialog.dart';

class PickImages {
  static Future<void> callPicker({
    required void Function(String) onCompleted,
    bool lockAspectRatio = false,
    CropStyle? cropStyle,
    CropAspectRatioPreset? initAspectRatio,
  }) async {
    final picker = ImagePicker();

    final res = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (res != null) {
      final creoppedPath = await cropImage(
        res.path,
        lockAspectRatio: lockAspectRatio,
        cropStyle: cropStyle,
        initAspectRatio: initAspectRatio,
      );
      if (creoppedPath != null) {
        onCompleted.call(creoppedPath.path);
      } else {
        CustomAlertDialog.showCustomDialog(
          title: 'Faild to crop image',
          typeAlert: TypeAlert.error,
        );
      }
    } else {
      CustomAlertDialog.showCustomDialog(
        title: 'Faild to pick image',
        typeAlert: TypeAlert.error,
      );
    }
  }

  static Future<void> pickImageFromCamera({
    required void Function(String) onCompleted,
    CropStyle? cropStyle,
    CropAspectRatioPreset? initAspectRatio,
    bool lockAspectRatio = false,
  }) async {
    final picker = ImagePicker();

    final res = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (res != null) {
      final creoppedPath = await cropImage(
        res.path,
        lockAspectRatio: lockAspectRatio,
        cropStyle: cropStyle,
        initAspectRatio: initAspectRatio,
      );
      if (creoppedPath != null) {
        onCompleted.call(creoppedPath.path);
      } else {
        CustomAlertDialog.showCustomDialog(
          title: 'Faild to crop image',
          typeAlert: TypeAlert.error,
        );
      }
    } else {
      CustomAlertDialog.showCustomDialog(
        title: 'Faild to capture image',
        typeAlert: TypeAlert.error,
      );
    }
  }

  static Future<CroppedFile?> cropImage(
    String path, {
    required bool lockAspectRatio,
    CropStyle? cropStyle,
    CropAspectRatioPreset? initAspectRatio,
  }) async {
    return ImageCropper().cropImage(
      sourcePath: path,
      uiSettings: [
        AndroidUiSettings(
          lockAspectRatio: lockAspectRatio,
          toolbarTitle: 'Bingo',
          backgroundColor: ColorResources.primary,
          toolbarColor: ColorResources.primary,
          toolbarWidgetColor: Colors.white,
          hideBottomControls: true,
          initAspectRatio: initAspectRatio ?? CropAspectRatioPreset.square,
          cropStyle: cropStyle ?? CropStyle.circle,
          aspectRatioPresets: [
            initAspectRatio ?? CropAspectRatioPreset.square,
          ],
        ),
        IOSUiSettings(
          aspectRatioLockEnabled: lockAspectRatio,
          title: 'Bingo',
          cropStyle: cropStyle ?? CropStyle.circle,
          aspectRatioPresets: [
            initAspectRatio ?? CropAspectRatioPreset.square,
          ],
        ),
      ],
    );
  }
}
