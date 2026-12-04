import 'package:eugy_cv/AcceuilPage.dart';
import 'package:eugy_cv/ApiExeption.dart';
import 'package:eugy_cv/ConnexionPage.dart';
import 'package:eugy_cv/Contact.dart';
import 'package:eugy_cv/Famille.dart';
import 'package:flutter/material.dart';


/// Écran principal après la connexion : barre de navigation en bas + 3 pages.
class Coque extends StatefulWidget {
  const Coque({super.key});

  @override
  State<Coque> createState() => _CoqueState();
}

class _CoqueState extends State<Coque> {
  int _page = 0;

  // Chargé une seule fois, partagé par l'accueil et le contact
  final Future<Etudiant?> _etudiant = ApiService.etudiant();

  static const _titres = ['Mon CV', 'Ma famille', 'Me contacter'];

  Future<void> _deconnexion() async {
    final oui = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Se déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );
    if (oui != true || !mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const ConnexionPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      AccueilPage(etudiant: _etudiant),
      const FamillePage(),
      ContactPage(etudiant: _etudiant),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titres[_page]),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: _deconnexion,
          ),
        ],
      ),
      body: IndexedStack(index: _page, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _page,
        onDestinationSelected: (i) {
          setState(() {
            _page = i;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'CV',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: 'Famille',
          ),
          NavigationDestination(
            icon: Icon(Icons.alternate_email),
            selectedIcon: Icon(Icons.alternate_email),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}