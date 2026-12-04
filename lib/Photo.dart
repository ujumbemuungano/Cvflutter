import 'package:flutter/material.dart';

import '../config.dart';
import '../theme.dart';

/// Photo : fichier de l'application ('assets/...'), adresse web ('https://...'),
/// chemin servi par l'API, ou icône si la source est vide ou illisible.
class Photo extends StatelessWidget {
  final String? source;
  final double? largeur;
  final double? hauteur;

  const Photo({super.key, this.source, this.largeur, this.hauteur});

  Widget _icone() => Container(
        color: champ,
        alignment: Alignment.center,
        child: const Icon(Icons.person, size: 44, color: turquoise),
      );

  @override
  Widget build(BuildContext context) {
    final src = (source ?? '').trim();
    Widget contenu;

    if (src.startsWith('assets/')) {
      contenu = Image.asset(
        src,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _icone(),
      );
    } else if (src.startsWith('http')) {
      contenu = Image.network(
        src,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _icone(),
      );
    } else if (src.isNotEmpty) {
      contenu = Image.network(
        '$apiBaseUrl/${src.replaceFirst(RegExp(r'^/'), '')}',
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _icone(),
      );
    } else {
      contenu = _icone();
    }

    return SizedBox(width: largeur, height: hauteur, child: contenu);
  }
}