
import 'package:talent_force_recruiter/app/app_utils/app_regex/app_regex.dart';

var appValidations = AppValidations.appValidations;

class AppValidations {
  AppValidations._();

  static final AppValidations appValidations = AppValidations._();

  bool validateEmail({required String email}) {
    var emailRegex = AppRegex.emailRegex;
    return emailRegex.hasMatch(email);
  }

  bool validateStrongPassword({required String password}) {
    var passwordRegex = AppRegex.passwordRegex;
    return passwordRegex.hasMatch(password);
  }

  bool validatePhoneNumber({required String usaPhoneNumber}) {
    var indianPhoneNumber = AppRegex.indianPhoneNumberRegex;
    return indianPhoneNumber.hasMatch(usaPhoneNumber);
  }

  bool validateNormalText({required String normalText}) {
    var normalTextRegex = AppRegex.normalTextRegex;
    return normalTextRegex.hasMatch(normalText);
  }

  bool validateWebsiteUrl({required String websiteUrl}) {
    var urlRegex = AppRegex.simpleUrlRegex;
    return urlRegex.hasMatch(websiteUrl);
  }

  bool validateName({required String name}) {
    var nameRegex = AppRegex.nameRegex;
    return nameRegex.hasMatch(name);
  }

  bool validatePinCode({required String pinCode}) {
    var pinCodeRegex = AppRegex.pincodeRegex;
    return pinCodeRegex.hasMatch(pinCode);
  }

  bool validateText({required String text}) {
    var hasTextRegex = AppRegex.hasTextRegex;
    return hasTextRegex.hasMatch(text);
  }
}
