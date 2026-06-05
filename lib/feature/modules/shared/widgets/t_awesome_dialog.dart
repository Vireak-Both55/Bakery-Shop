import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_under_line_input_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TAwesomeDialog {
  static Future<dynamic> successfulDialog({
    required String title,
    required String description,
  }) async {
    return AwesomeDialog(
      context: Get.context!,
      dialogType: DialogType.success,
      animType: AnimType.scale,
      title: title,
      desc: description,
      autoHide: const Duration(seconds: 2),
    ).show();
  }

  static Future<dynamic> confirmationDeleteDialog({
    required BuildContext context,
    String? title,
    String? name,
    VoidCallback? onConfirm,
  }) async {
    return AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.scale,
      title: title,
      desc:
          'Are you sure you want to delete "$name"? This action cannot be undone.',
      btnCancelOnPress: () {},
      btnOkText: 'Yes, delete it',
      btnCancelColor: TBrandColor.gray,
      btnOkColor: Colors.red,
      btnOkOnPress: onConfirm,
    ).show();
  }

  static Future<dynamic> confirmationDeleteOrderHistoryDialog({
    required BuildContext context,
    String? title,
    String? name,
    VoidCallback? onConfirm,
  }) async {
    return AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.scale,
      title: title,
      desc:
          "Are you sure you want to delete this order? Once deleted, this order cannot be recovered.",
      btnCancelOnPress: () {},
      btnOkText: 'Yes, delete it',
      btnCancelColor: TBrandColor.gray,
      btnOkColor: Colors.red,
      btnOkOnPress: onConfirm,
    ).show();
  }

  static AwesomeDialog openKHQRDialog({
    required String title,
    required String description,
    VoidCallback? download,
    VoidCallback? onDismiss,
    VoidCallback? onOk,
    Widget? childern,
    Function(DismissType type)? onDismissCallback,
  }) {
    final dialog = AwesomeDialog(
      context: Get.context!,
      dialogType: DialogType.noHeader,
      animType: AnimType.scale,
      title: title,
      body: childern,
      desc: description,
      btnOkIcon: Icons.close,
      btnCancelIcon: Icons.download,
      btnOkText: "Cancel",
      btnOkOnPress: onOk,
      btnCancelOnPress: download,
      btnCancelText: "Download",
      btnOkColor: TBrandColor.primary500,
      btnCancelColor: TBrandColor.primary600,
      onDismissCallback: onDismissCallback,
    );

    dialog.show();

    return dialog;
  }

  static Future<dynamic> editLocationDialogForm({
    required BuildContext context,
    TextEditingController? controller,
    VoidCallback? onpress,
    String? title,
    String? name,
    VoidCallback? onConfirm,
  }) async {
    return AwesomeDialog(
      btnOk: ElevatedButton(onPressed: onpress, child: Text("Edit & Save")),
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.scale,
      keyboardAware: true,
      body: Padding(
        padding: EdgeInsetsGeometry.all(TSpace.spacePadding),
        child: Column(
          children: [
            Text("Input Your current Location"),
            Material(
              child: TUnderLineInputBorder(
                controller: controller,
                hintText: "Enter your current location",
              ),
            ),
          ],
        ),
      ),
    )..show();
  }

  static Future<dynamic> editPhoneNumberDialogForm({
    required BuildContext context,
    TextEditingController? controller,
    VoidCallback? onpress,
    String? title,
    String? name,
    VoidCallback? onConfirm,
  }) async {
    return AwesomeDialog(
      btnOk: ElevatedButton(onPressed: onpress, child: Text("Edit & Save")),
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.scale,
      keyboardAware: true,
      body: Padding(
        padding: EdgeInsetsGeometry.all(TSpace.spacePadding),
        child: Column(
          children: [
            Text("Input Your current Phone Number"),
            Material(
              child: TUnderLineInputBorder(
                controller: controller,
                hintText: "Enter your current Phone Number",
              ),
            ),
          ],
        ),
      ),
    )..show();
  }
}
