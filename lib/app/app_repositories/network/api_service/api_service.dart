import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:talent_force_recruiter/app/app_repositories/local/sharedPreferences_helper.dart';
import '../../../app_exports/app_exports.dart';
import '../../../app_utils/api_constants/api_constants.dart';

// Custom Exception for no internet connection
class NoInternetException implements Exception {
  final String message;

  NoInternetException([this.message = "No internet connection"]);

  @override
  String toString() => message;
}

// ✅ ADD: Custom API Exception
class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}


var apiService = ApiService.apiService;

class ApiService {
  ApiService._();

  static final ApiService apiService = ApiService._();
  static const Duration defaultTimeOut = Duration(seconds: 60);
  static const String _fcmTokenKey = 'fcm_token';


  /// Check internet connectivity
  Future<bool> _isConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  // ✅ ADD: Centralized status code handler
  Map<String, dynamic> _handleStatusCode(http.Response response) {
    final Map<String, dynamic> body = jsonDecode(response.body);

    switch (response.statusCode) {
      case 200:
      case 201:
        return {"success": true, "body": body};

      case 400:
        throw ApiException("Oops!: ${body['message'] ?? 'Invalid request data.'}");
      case 401:
        throw ApiException("Unauthorized: Please login again.");
      case 403:
        if (body.containsKey("status") && body["status"] == "LIMIT_REACHED") {
          return {"success": false, "body": body};
        }
        throw ApiException(body["message"] ?? "Forbidden: Access denied.");
      case 404:
        throw ApiException("Not Found: Resource not found.");
      case 409: // 👈 ADD THIS NEW CASE
        throw ApiException(body["message"] ?? "Conflict: School already exists.");
      case 429:
        throw ApiException("Too Many Requests: Please try again later.");
      case 500:
        throw ApiException("Internal Server Error: Something went wrong.");
      case 503:
        throw ApiException("Service Unavailable: Try again later.");
      default:
        throw ApiException("Unexpected Error: ${response.statusCode}");
    }
  }

  // Future<T> performGetRequest<T>({
  //   required String endPoint,
  //   Map<String, String>? queryParams,
  //   Map<String, String>? headers,
  //   required T Function(Map<String, dynamic>) successFromJson,
  //   required T Function(Map<String, dynamic>) errorFromJson,
  // }) async {
  //   if (!await _isConnected()) {
  //     throw NoInternetException();
  //   }
  //
  //   final url = "${ApiConstants.baseUrl}$endPoint";
  //   final uri = Uri.parse(url).replace(queryParameters: queryParams);
  //
  //   // 1️⃣ TOKEN LOADED FROM SHARED PREFS
  //   final bearerToken = await sharedPreferencesHelper.getAccessToken();
  //   print("🔑 [ApiService] TOKEN USED FOR GET REQUEST: $bearerToken");
  //
  //   // Default headers
  //   final defaultHeaders = {
  //     "Content-Type": "application/json",
  //     "Authorization": "Bearer $bearerToken",
  //   };
  //
  //   final mergedHeaders = {...defaultHeaders, if (headers != null) ...headers};
  //
  //   try {
  //
  //     // 2️⃣ BEFORE MAKING REQUEST → PRINT FINAL HEADERS + TOKEN
  //     print("🚀 FINAL GET REQUEST TOKEN SENT: $bearerToken");
  //     print("📌 MERGED HEADERS: $mergedHeaders");
  //     print("🌍 REQUESTING URL: $uri");
  //
  //     final response = await http
  //         .get(uri, headers: mergedHeaders)
  //         .timeout(defaultTimeOut);
  //
  //     // 3️⃣ AFTER RECEIVING RESPONSE → PRINT BODY
  //     print("🌍 FULL URL: $url");
  //     print("🔑 TOKEN: $bearerToken");
  //     print("📥 API RESPONSE: ${response.body}");
  //
  //     final Map<String, dynamic> serverResponse = jsonDecode(response.body);
  //
  //     try {
  //       final handled = _handleStatusCode(response);
  //       return successFromJson(handled['body']);
  //     } on ApiException catch (e) {
  //       return errorFromJson({"success": false, "message": e.message});
  //     }
  //
  //   } on TimeoutException {
  //     return errorFromJson({"success": false, "message": "Request timed out."});
  //   } catch (error) {
  //     if (error is NoInternetException) rethrow;
  //     return errorFromJson({"success": false, "message": "$error"});
  //   }
  // }



  // /// Perform GET request
  Future<T> performGetRequest<T>({
    required String endPoint,
    Map<String, String>? queryParams,
    Map<String, String>? headers, // 👈 optional now
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }

    final url = "${ApiConstants.baseUrl}$endPoint";
    final uri = Uri.parse(url).replace(queryParameters: queryParams);
    final bearerToken = await sharedPreferencesHelper.getAccessToken();


    /*final bearerToken =
        await sharedPreferencesHelper.getAccessToken();*/
    // Default headers
    final defaultHeaders = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };

    // Merge defaults + user-supplied headers


    final mergedHeaders = {...defaultHeaders, if (headers != null) ...headers};
    try {
      final response = await http
          .get(uri, headers: mergedHeaders)
          .timeout(defaultTimeOut);

      print("🌍 FULL URL: $url");
      print("🔑 TOKEN: $bearerToken");
      print("📥 API RESPONSE: ${response.body}");


      final Map<String, dynamic> serverResponse = jsonDecode(response.body);


      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);

      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }



  /// Perform POST request
  Future<T> performPostRequest<T>({
    required String endpoint,
    required Map<String, dynamic> requestBody,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }

    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);
    final bearerToken = await sharedPreferencesHelper.getAccessToken();

    // final bearerToken = sharedPreferencesHelper.getAccessToken();
    /*final bearerToken =
        await sharedPreferencesHelper.getAccessToken();*/

    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };

    print("🪪 Final Authorization Header: Bearer $bearerToken");

    try {
      final response = await http
          .post(uri, headers: headers, body: json.encode(requestBody))
          .timeout(defaultTimeOut);

      print('🌍 FULL URL: ${ApiConstants.baseUrl}$endpoint');
      print('📤 REQUEST BODY: $requestBody');
      print('🔐 TOKEN: ${await sharedPreferencesHelper.getAccessToken()}');

      print('📥 RESPONSE STATUS: ${response.statusCode}');
      print('📥 RESPONSE BODY: ${response.body}');


      final Map<String, dynamic> serverResponse = json.decode(response.body);

      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        // ✅ If backend already sent structured error (LIMIT_REACHED etc)
        final Map<String, dynamic>? errorBody =
        response.body.isNotEmpty ? jsonDecode(response.body) : null;

        if (errorBody != null && errorBody.containsKey("status")) {
          return errorFromJson(errorBody);
        }

        return errorFromJson({"success": false, "message": e.message});
      }


    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }

  /// Perform PUT request
  Future<T> performPutRequest<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }
    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);
    final bearerToken = await sharedPreferencesHelper.getAccessToken();
    ;
    /* final bearerToken =
        await sharedPreferencesHelper.getAccessToken();*/
    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };
    try {
      final response = await http
          .put(uri, headers: headers, body: json.encode(body))
          .timeout(defaultTimeOut);

      final Map<String, dynamic> serverResponse = json.decode(response.body);

      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }

  /// Perform DELETE request
  Future<T> performDeleteRequest<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }

    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);
    final bearerToken = await sharedPreferencesHelper.getAccessToken();
    ;

    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };

    try {
      final response = await http
          .delete(uri, headers: headers)
          .timeout(defaultTimeOut);

      final Map<String, dynamic> serverResponse = json.decode(response.body);

      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }

  /// Perform PATCH request
  Future<T> performPatchRequest<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }

    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);
    final bearerToken = await sharedPreferencesHelper.getAccessToken();

    if (bearerToken == null) {
      return errorFromJson({
        "success": false,
        "message": "Authorization token is missing.",
      });
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $bearerToken",
    };

    try {
      final response = await http
          .patch(uri, headers: headers, body: json.encode(body))
          .timeout(defaultTimeOut);

      final Map<String, dynamic> serverResponse = json.decode(response.body);

      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }

  /// Perform Authentication POST request (no token)
  Future<T> performAuthenticationPostRequest<T>({
    required String endpoint,
    required Map<String, dynamic> credentials,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) {
      throw NoInternetException();
    }

    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);

    final headers = {"Content-Type": "application/json"};

    try {
      final response = await http
          .post(uri, headers: headers, body: json.encode(credentials))
          .timeout(defaultTimeOut);

      final Map<String, dynamic> serverResponse = json.decode(response.body);

      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      if (error is NoInternetException) rethrow;
      return errorFromJson({"success": false, "message": "$error"});
    }
  }

  /// Perform Multipart POST request (with files)

  Future<T> performMultipartRequest<T>({
    required String endpoint,
    required String method, // NEW: "POST" or "PUT"
    required Map<String, String> fields,
    required List<String> files,
    required List<String> fileKeyNames,
    required List<String> fileNames,
    required T Function(Map<String, dynamic>) successFromJson,
    required T Function(Map<String, dynamic>) errorFromJson,
  }) async {
    if (!await _isConnected()) throw NoInternetException();

    final url = "${ApiConstants.baseUrl}$endpoint";
    final uri = Uri.parse(url);

    try {
      var request = http.MultipartRequest(method, uri); // <-- use method

      // Add token
      final token = await sharedPreferencesHelper.getAccessToken() ?? "";

      debugPrint("🔐 Bearer token: $token");

      if (token.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // Add fields
      request.fields.addAll(fields);

      // Add files
      for (int i = 0; i < files.length; i++) {
        request.files.add(
          await http.MultipartFile.fromPath(
            fileKeyNames[i],
            files[i],
            filename: fileNames[i],
          ),
        );
      }

      var streamedResponse = await request.send().timeout(defaultTimeOut);
      var response = await http.Response.fromStream(streamedResponse);
      final Map<String, dynamic> serverResponse = json.decode(response.body);


      print("📥 RAW RESPONSE BODY:");
      print(response.body);



      try {
        final handled = _handleStatusCode(response);
        return successFromJson(handled['body']);
      } on ApiException catch (e) {
        return errorFromJson({"success": false, "message": e.message});
      }

    } on TimeoutException {
      return errorFromJson({"success": false, "message": "Request timed out."});
    } catch (error) {
      return errorFromJson({
        "success": false,
        "message": "An error occurred: $error",
      });
    }
  }




  //

  /// 🔥 Send FCM token to backend
  Future<bool> sendFcmToken(String token) async {
    if (!await _isConnected()) throw NoInternetException();

    final url = "${ApiConstants.baseUrl}${ApiConstants.verifyOtpApiEndpoint}";
    final uri = Uri.parse(url);

    final bearerToken = await sharedPreferencesHelper.getAccessToken();

    final headers = {
      "Content-Type": "application/json",
      if (bearerToken != null) "Authorization": "Bearer $bearerToken",
    };

    final body = {
      "fcm_token": token,
    };

    print("📤 SENDING FCM TOKEN TO BACKEND: $token");

    try {
      final response = await http
          .post(uri, headers: headers, body: json.encode(body))
          .timeout(defaultTimeOut);

      print("📥 RESPONSE: ${response.statusCode} ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on TimeoutException {
      print("⏳ Timeout while sending FCM token.");
      return false;
    } catch (e) {
      print("❌ Error sending FCM token: $e");
      return false;
    }
  }






}
