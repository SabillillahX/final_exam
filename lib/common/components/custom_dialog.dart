import 'package:final_exam/common/theme/fonts.dart';
import 'package:flashy_flushbar/flashy_flushbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../theme/colors.dart';
import '../theme/sizing.dart';
import '../utils/responsive_constants.dart';

void errorSnackBar(String message) {
  return FlashyFlushbar(
    backgroundColor: errorColor,
    duration: const Duration(seconds: 2),
    leadingWidget: const Icon(Icons.error_outline_outlined, color: whiteColor),
    message: message,
    messageStyle: fontReguler.copyWith(color: whiteColor, fontSize: 14),
  ).show();
}

void successSnackBar(String message) {
  return FlashyFlushbar(
    backgroundColor: successColor,
    duration: const Duration(seconds: 2),
    leadingWidget:
        const Icon(Icons.check_circle_outline_outlined, color: whiteColor),
    message: message,
    messageStyle: fontReguler.copyWith(color: whiteColor, fontSize: 14),
  ).show();
}


class NoConnectionDialog extends StatelessWidget {
  const NoConnectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    ResponsiveConstants.init(context);

    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      content: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: ResponsiveConstants.marginMedium,
          horizontal: ResponsiveConstants.marginLarge,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(roundedLarge),
          color: whiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: context.pop,
                  child: Icon(Icons.close_rounded),
                ),
              ],
            ),
            Text(
              'Koneksi Terputus',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: fontReguler.copyWith(fontSize: 18, color: blackColor),
            ),
            // SizedBox(height: ResponsiveConstants.marginLarge),
            // // Image.asset(
            // //   Asset.iconNoInternet,
            // //   width: 48,
            // // ),
            SizedBox(height: ResponsiveConstants.marginLarge),
            Text(
              'Anda tidak terhubung ke jaringan internet',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: fontReguler.copyWith(fontSize: 14, color: blackColor),
            ),
          ],
        ),
      ),
    );
  }
}

class LoadingAnimationDialog extends StatelessWidget {
  const LoadingAnimationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    ResponsiveConstants.init(context);

    return Center(
      child: Container(
        padding: EdgeInsets.all(ResponsiveConstants.paddingLarge),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(roundedLarge)),
        ),
        child: LoadingAnimationWidget.waveDots(
          color: primaryColor,
          size: 32,
        ),
      ),
    );
  }
}

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: whiteColor,
      content: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(roundedLarge),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: context.pop,
                child: Icon(Icons.close_rounded),
              ),
            ),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: fontReguler.copyWith(
                fontSize: 18,
                color: blackColor,
              ),
            ),
            // SizedBox(height: ResponsiveConstants.marginLarge),
            // Image.asset(
            //   Asset.iconError,
            //   width: 48,
            // ),
            SizedBox(height: ResponsiveConstants.marginLarge),
            Text(
              message,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: fontReguler.copyWith(
                color: blackColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}