import 'dart:ui';

import 'package:flutter/material.dart';

import '../../app_exports/app_exports.dart';

Widget customLoaderWidget() {
  return Stack(
    children: [
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(color: AppColors.text.withOpacity(0)),
      ),
      const Center(child: CircularProgressIndicator(color: AppColors.primary)),
    ],
  );
}
