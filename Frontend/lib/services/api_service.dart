
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://online-testing-app.onrender.com/api';
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // Save the JWT token after successful login or registration.
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  // Retrieve the saved token.
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // Remove the token during logout.
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    dio.options.headers.remove('Authorization');
  }

  // Attach the token to protected API requests.
  static Future<void> setAuthHeader() async {
    final token = await getToken();

    if (token != null) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      dio.options.headers.remove('Authorization');
    }
  }

  // Register a new student.
  static Future<Response> register({
    required String name,
    required String email,
    required String password,
    required String studentId,
  }) async {
    final response = await dio.post(
      '/auth/register',
      data: {
        'name': name,
        'email': email,
        'password': password,
        'studentId': studentId,
      },
    );

    final token = response.data['data']['token'];
    await saveToken(token);
    await setAuthHeader();

    return response;
  }

  // Log in an existing student.
  static Future<Response> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    final token = response.data['data']['token'];
    await saveToken(token);
    await setAuthHeader();

    return response;
  }

  // Fetch the logged-in student's profile.
  static Future<Response> getProfile() async {
    await setAuthHeader();
    return await dio.get('/auth/profile');
  }
}
