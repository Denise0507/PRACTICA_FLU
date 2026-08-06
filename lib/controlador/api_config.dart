import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

String get apiUrl {
  if (kIsWeb) {
    return 'http://localhost:3000/api';
  } else if (Platform.isAndroid||Platform.isIOS) {
    return 'https://repossess-oxidation-frisk.ngrok-free.dev/api'; // Para Android y iOS
  } else {
    return 'http://localhost:3000/api'; // Para Windows Desktop, etc.
  }
}
