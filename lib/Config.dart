import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// Port de l'API (celui affiché par le serveur au démarrage).
const int portApi = 8080;

/// VRAI TÉLÉPHONE : mettez ici l'adresse IPv4 du PC (commande `ipconfig`),
/// par exemple '192.168.1.20'. Laissez null pour l'émulateur et Windows.
String? ipPcPourTelephone;

/// Adresse de l'API choisie automatiquement :
/// - IP du PC si elle est renseignée ci-dessus
/// - émulateur Android : 10.0.2.2 (= le PC)
/// - Windows / navigateur : localhost
String get apiBaseUrl {
  if (ipPcPourTelephone != null) return 'http://$ipPcPourTelephone:$portApi';
  if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:$portApi';
  return 'http://localhost:$portApi';
}