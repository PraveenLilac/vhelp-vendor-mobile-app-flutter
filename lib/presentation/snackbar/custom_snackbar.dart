import 'package:flutter/material.dart';
import 'package:flutter_dropdown_alert/alert_controller.dart';
import 'package:flutter_dropdown_alert/model/data_alert.dart';

// void showCustomSnackBar(BuildContext context,String message, {bool isError = true}) {
//   if(message != null && message.isNotEmpty) {
//     ElegantNotification(
//       icon:isError?Icon(Icons.warning_amber,color: Colors.white,): Icon(Icons.verified,color: Colors.white,),
//       width: Get.width/1.1,
//       height: 58,
//       progressIndicatorColor: Theme.of(context).primaryColor,
//       background:isError?Theme.of(context).dividerColor: Theme.of(context).secondaryHeaderColor,
//       isDismissable: false,
//       showProgressIndicator: false,
//       stackedOptions: StackedOptions(
//         key: 'top',
//         type: StackedType.same,
//         itemOffset: const Offset(0, 0),
//       ),
//       title:  Text(isError?'Failed':'Success',style: poppinsBold.copyWith(
//         color: Theme.of(context).cardColor,
//         fontSize: Dimensions.fontSizeDefault,
//       ),),
//       description: Text(message,style: poppinsRegular.copyWith(
//         color: Theme.of(context).cardColor,
//         fontSize: Dimensions.fontSizeDefault,
//       ),),
//       onDismiss: () {
//         //Message when the notification is dismissed
//       },
//       onNotificationPressed: () {
//         //Message when the notification is pressed
//       },
//     ).show(context);
//   }
// }
void showCustomSnackBar({
  BuildContext? context,
  required String text,
  String? subtitle,
  bool isError = false,
  Map<String, dynamic>? payload,
  TypeAlert typeAlert = TypeAlert.success,
}) {
  AlertController.show(
    text,
    subtitle ?? '',
    isError ? TypeAlert.error : TypeAlert.success,
    payload,
  );
}
