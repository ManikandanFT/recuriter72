class AppRegex {
  static var emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static var passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );
  static var indianPhoneNumberRegex = RegExp(
    r'^(?:\+91[\-\s]?|91[\-\s]?|0)?[6-9]\d{9}$',
  );

  static var normalTextRegex = RegExp(r'^[a-zA-Z0-9\s]+$');
  static var age18AndRegExp = RegExp(r'^(1[8-9]|[2-9]\d+)$');
  static var simpleUrlRegex = RegExp(
    r'^(https?:\/\/)?(www\.)?[a-zA-Z0-9\-]+\.[a-zA-Z]{2,}([\/\w\.-]*)*\/?$',
  );
  static var pincodeRegex = RegExp(r'^[1-9][0-9]{5}$');
  static var nameRegex = RegExp(r"^[a-zA-Z\s\.\-']+$");
  static var hasTextRegex = RegExp(r'^(?!\s*$).+');
}
