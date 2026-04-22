import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherHelper {
  static Future<void> launch(BuildContext context, String url) async {
    final s = url.trim();
    if (s.isEmpty) {
      _showError(context, 'No URL available.');
      return;
    }

    final uri = Uri.tryParse(s);
    if (uri == null || !(uri.scheme == 'http' || uri.scheme == 'https')) {
      _showError(context, 'Invalid URL: $s');
      return;
    }

    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        _showError(context, 'Could not open link in browser.');
      }
    } catch (e) {
      _showError(context, 'An error occurred: $e');
    }
  }

  static void _showError(BuildContext context, String msg) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
