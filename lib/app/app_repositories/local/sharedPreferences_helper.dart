import 'package:shared_preferences/shared_preferences.dart';


var sharedPreferencesHelper = SharedPreferencesHelper.sharedPreferencesHelper;

class SharedPreferencesHelper {
  SharedPreferencesHelper._();

  static final SharedPreferencesHelper sharedPreferencesHelper =
      SharedPreferencesHelper._();

  SharedPreferences? sharedPreferences;

  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static const String _accessTokenKey = 'accessToken';
  static const String _isNewUserKey = 'isNewUserKey';
  static const String _isLoginKey = 'isLogin';
  static const String _isProfileCompletedKey = 'isProfileCompleted';
  static const String _fcmTokenKey = 'fcm_token';
  static const String _showProfileSuccessPopupKey = "showProfileSuccessPopup";
  static const String _phoneNumberKey = 'phone_number';
  static const String _isTermsAcceptedKey = 'isTermsAccepted';


  /// Store And Retrieve Access Token
  // Future<void> setAccessToken({required String accessToken}) async {
  //   if (sharedPreferences != null) {
  //     await sharedPreferences?.setString(_accessTokenKey, accessToken);
  //   }
  // }
  //
  // Future<String?> getAccessToken() async {
  //   return sharedPreferences?.getString(_accessTokenKey);
  // }
  Future<void> setAccessToken({required String accessToken}) async {
    print("📝 SAVING TOKEN: $accessToken");
    await sharedPreferences?.setString(_accessTokenKey, accessToken);
    print("📌 TOKEN SAVED: ${sharedPreferences?.getString(_accessTokenKey)}");
  }

  Future<String?> getAccessToken() async {
    final token = sharedPreferences?.getString(_accessTokenKey);
    print("🔑 LOADED TOKEN FROM PREFS: $token");
    return token;
  }


  /// Store And Retrieve Is User Already Login
  Future<void> setIsNewUser({required bool isNewUser}) async {
    if (sharedPreferences != null) {
      await sharedPreferences?.setBool(_isNewUserKey, isNewUser);
    }
  }

  Future<bool> getIsNewUser() async {
    return sharedPreferences?.getBool(_isNewUserKey) ?? true;
  }

  Future<void> setIsLogin({required bool isLogin}) async {
    await sharedPreferences?.setBool(_isLoginKey, isLogin);
  }

  Future<bool> getIsLogin() async {
    return sharedPreferences?.getBool(_isLoginKey) ?? false;
  }

  Future<void> setIsProfileCompleted({required bool isCompleted}) async {
    await sharedPreferences?.setBool(_isProfileCompletedKey, isCompleted);
  }

  Future<bool> getIsProfileCompleted() async {
    return sharedPreferences?.getBool(_isProfileCompletedKey) ?? false;
  }
  Future<void> setFcmToken(String token) async {
    await sharedPreferences?.setString(_fcmTokenKey, token);
  }

  Future<String?> getFcmToken() async {
    return sharedPreferences?.getString(_fcmTokenKey);
  }

  /// Clear all stored preferences (used during logout)
  Future<void> clearAll() async {
    await sharedPreferences?.clear();
  }





  Future<void> setShowProfileSuccessPopup(bool value) async {
    await sharedPreferences?.setBool(_showProfileSuccessPopupKey, value);
  }

  Future<bool> getShowProfileSuccessPopup() async {
    return sharedPreferences?.getBool(_showProfileSuccessPopupKey) ?? false;
  }


  /// Store Phone Number (OTP time)
  Future<void> setPhoneNumber({required String phoneNumber}) async {
    print("📱 SAVING PHONE NUMBER: $phoneNumber");
    await sharedPreferences?.setString(_phoneNumberKey, phoneNumber);
  }

  /// Get Stored Phone Number
  Future<String?> getPhoneNumber() async {
    final phone = sharedPreferences?.getString(_phoneNumberKey);
    print("📲 LOADED PHONE NUMBER FROM PREFS: $phone");
    return phone;
  }

  /// Store Terms & Conditions Acceptance Status
  Future<void> setIsTermsAccepted({required bool isAccepted}) async {
    await sharedPreferences?.setBool(_isTermsAcceptedKey, isAccepted);
  }

  /// Get Terms & Conditions Acceptance Status
  Future<bool> getIsTermsAccepted() async {
    return sharedPreferences?.getBool(_isTermsAcceptedKey) ?? false;
  }

}
