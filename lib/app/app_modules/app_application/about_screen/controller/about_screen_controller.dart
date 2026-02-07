// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_images/app_images.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

//
// class AboutScreenController extends GetxController{
//   final List<String> socialImages = [
//
//     AppImages.instagramImage,
//     AppImages.faceBookImage,
//     AppImages.linkedinImage,
//
//     AppImages.xImage,
//   ];
// }


import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_utils/app_images/app_images.dart';
import 'package:url_launcher/url_launcher.dart';


class AboutScreenController extends GetxController {

  final List<Map<String, String>> socialLinks = [
    {
      "image": AppImages.instagramImage,
      "url": "https://www.instagram.com/hire.ezeeapp/?utm_source=qr&igsh=MWt4MmxxMXVqODR4NA%3D%3D#"
    },
    {
      "image": AppImages.faceBookImage,
      "url": "https://www.facebook.com/people/HireEzee/61586308915411/?rdid=55NNj0qSlx6B3mKL&share_url=https%3A%2F%2Fwww.facebook.com%2Fshare%2F17d8Yzjdze%2F"
    },
    {
      "image": AppImages.linkedinImage,
      "url": "https://www.linkedin.com/in/hireezee-app-64a3383a4"
    },
    {
      "image": AppImages.xImage,
      "url": "https://x.com/HireEzee"
    },
  ];

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

}
