import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final _storageService = StorageService();
  String? _token;
  bool _isLoading = false;

  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;

  // Cek Session saat aplikasi pertama kali dibuka
  Future<void> checkSession() async {
    _token = await _storageService.getToken();
    notifyListeners();
  }

  // Fungsi Login menggunakan Laravel Backend
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // GANTI URL KE SERVER LOKAL LARAVEL
    final url = Uri.parse('http://127.0.0.1:8000/api/login'); 
    
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json', // Wajib untuk Laravel agar me-return JSON
        },
        body: jsonEncode({'email': email, 'password': password}),
      );

      print("DEBUG LOGIN STATUS: ${response.statusCode}");
      print("DEBUG LOGIN BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token']; 
        await _storageService.saveToken(_token!);
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      print("Error Login: $e");
    }
    
    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Fungsi Register menggunakan Laravel Backend
  Future<bool> register(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // GANTI URL KE SERVER LOKAL LARAVEL
    final url = Uri.parse('http://127.0.0.1:8000/api/register'); 
    
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json', // Wajib untuk Laravel agar me-return JSON
        },
        body: jsonEncode({'email': email, 'password': password}),
      );

      print("DEBUG REGISTER STATUS: ${response.statusCode}");
      print("DEBUG REGISTER BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token']; 
        await _storageService.saveToken(_token!);
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      print("Error Register: $e");
    }
    
    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Fungsi Logout
  Future<void> logout() async {
    _token = null;
    await _storageService.deleteToken();
    notifyListeners();
  }
}