import 'package:flutter/foundation.dart';
import 'package:googleapis_auth/auth_io.dart';

class YouTubeApiAuth extends ChangeNotifier {
  AuthClient? authClient;

  Future<void> login(ClientId clientId, List<String> scopes) async {
    authClient = await clientViaUserConsent(
      clientId,
      scopes,
      (url) {
        if (kDebugMode) {
          print('Please go to the following URL and grant access:');
          print('  => $url');
          print('');
        }
      },
    );
    notifyListeners();
  }
}
