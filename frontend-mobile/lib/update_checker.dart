import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

// The app reads this small file every time it opens.
// When you release a new version, update "version" in version.json
// in the GitHub repo and upload the new APK to GitHub Releases.
const String _versionFileUrl =
    'https://raw.githubusercontent.com/hishamtaha-ai/AI-Investment-Advisor-Platform/main/version.json';

Future<void> checkForUpdate(BuildContext context) async {
  try {
    final response = await http
        .get(Uri.parse(_versionFileUrl))
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) return;

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final latestVersion = data['version'] as String? ?? '';
    final downloadUrl = data['url'] as String? ?? '';
    final notes = data['notes'] as String? ?? '';
    if (latestVersion.isEmpty || downloadUrl.isEmpty) return;

    final info = await PackageInfo.fromPlatform();
    final currentVersion = info.version;

    if (!_isNewer(latestVersion, currentVersion)) return;
    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Update available'),
        content: Text(
          notes.isEmpty
              ? 'A new version of NAZRA ($latestVersion) is available. '
                  'Please update to get the latest features.'
              : notes,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Later'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await launchUrl(
                Uri.parse(downloadUrl),
                mode: LaunchMode.externalApplication,
              );
            },
            child: const Text('Update now'),
          ),
        ],
      ),
    );
  } catch (_) {
    // No internet or file not found: stay silent, never block the app.
  }
}

bool _isNewer(String latest, String current) {
  final latestParts = latest.split('.').map(int.tryParse).toList();
  final currentParts = current.split('.').map(int.tryParse).toList();
  for (var i = 0; i < 3; i++) {
    final l = i < latestParts.length ? (latestParts[i] ?? 0) : 0;
    final c = i < currentParts.length ? (currentParts[i] ?? 0) : 0;
    if (l != c) return l > c;
  }
  return false;
}
