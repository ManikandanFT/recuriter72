import 'package:flutter/cupertino.dart';

var screenUtil = ScreenUtils.screenUtil;

class ScreenUtils {
  ScreenUtils._();

  static final ScreenUtils screenUtil = ScreenUtils._();

  // Screen Height
  double height({required BuildContext context}) {
    double height = MediaQuery.of(context).size.height;
    return height;
  }

  // Screen Width
  double width({required BuildContext context}) {
    double width = MediaQuery.of(context).size.width;
    return width;
  }

}