import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';

/// Service class to handle Chapa payment gateway integration.
class ChapaService {
  // TODO: Replace with your actual secret key from Chapa Dashboard
  static const String _secretKey = 'YOUR_CHAPA_SECRET_KEY';
  static const String _baseUrl = 'https://api.chapa.co/v1';

  /// Initializes a transaction with Chapa and returns the checkout URL.
  Future<String?> initializePayment({
    required double amount,
    required String email,
    required String firstName,
    required String lastName,
    required String txRef,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/transaction/initialize'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'amount': amount.toString(),
          'currency': 'ETB',
          'email': email,
          'first_name': firstName,
          'last_name': lastName,
          'tx_ref': txRef,
          'callback_url': 'https://your-callback-url.com', // Optional
          'return_url': 'https://your-return-url.com', // Optional
          'customization[title]': 'Rental House Booking',
          'customization[description]': 'Payment for rental house booking',
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'success') {
        return data['data']['checkout_url'];
      } else {
        debugPrint('Chapa Initialization Error: ${data['message']}');
        return null;
      }
    } catch (e) {
      debugPrint('Chapa Service Error: $e');
      return null;
    }
  }

  /// Verifies a transaction using its reference.
  Future<bool> verifyPayment(String txRef) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/transaction/verify/$txRef'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
        },
      );

      final data = jsonDecode(response.body);
      return response.statusCode == 200 && data['status'] == 'success';
    } catch (e) {
      debugPrint('Chapa Verification Error: $e');
      return false;
    }
  }

  /// Launches the Chapa checkout URL in a browser or webview.
  Future<void> launchCheckout(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
