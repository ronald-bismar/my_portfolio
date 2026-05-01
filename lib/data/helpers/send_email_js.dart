import 'dart:convert';

import 'package:http/http.dart' as http;

Future<bool> sendEmailWithEmailJS({
  required String name,
  required String email,
  required String subject,
  required String message,
}) async {
  const serviceId = 'service_tlryt9t'; // de EmailJS
  const templateId = 'template_apvls44'; // de EmailJS
  const publicKey = 'ce9GxL1joc_tIdyHB'; // de EmailJS → Account → Public Key

  final response = await http.post(
    Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': publicKey,
      'template_params': {
        'from_name': name,
        'from_email': email,
        'email': email, // 👈 para el Reply To del template
        'name': name, // 👈 para el {{name}} del From Name
        'subject': subject,
        'message': message,
      },
    }),
  );

  return response.statusCode == 200;
}
