import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class ImagePickerDialog extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  const ImagePickerDialog(
      {super.key, required this.onCameraTap, required this.onGalleryTap});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: getWidth(243),
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(9)),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: getWidth(16)),
                Text("Upload From",
                    style: AppStyles.whiteTextStyle().copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    )),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                        color: kWhiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                          child: Icon(Icons.close,
                              color: kSecondaryColor, size: 16.sp))),
                ),
              ],
            ),
            SizedBox(height: getHeight(16)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: onGalleryTap,
                  child: Image.asset(
                    kGalleryIcon,
                    height: getHeight(24),
                    width: getWidth(24),
                  ),
                ),
                SizedBox(width: getWidth(16)),
                GestureDetector(
                  onTap: onCameraTap,
                  child: Image.asset(
                    kCameraIcon,
                    height: getHeight(24),
                    width: getWidth(24),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
