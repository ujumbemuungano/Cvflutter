import 'package:eugy_cv/ApiExeption.dart';
import 'package:eugy_cv/FormulaireMembre.dart';
import 'package:eugy_cv/Photo.dart';
import 'package:eugy_cv/Util.dart';
import 'package:eugy_cv/theme.dart';
import 'package:flutter/material.dart';

/// Liste de la famille : appui sur une carte = détails, puis modifier / supprimer.
class FamillePage extends StatefulWidget {
  const FamillePage({super.key});

  @override
  State<FamillePage> createState() => _FamillePageState();
}

class _FamillePageState extends State<FamillePage> {
  late Future<List<FamilleMembre>> _futur = ApiService.famille();

  Future<void> _recharger() async {
    setState(() {
      _futur = ApiService.famille();
    });
    await _futur.catchError((_) => <FamilleMembre>[]);
  }

  // Ajout (membre == null) ou modification
  Future<void> _ouvrirFormulaire({FamilleMembre? membre}) async {
    final change = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => FormulaireMembrePage(membre: membre)),
    );
    if (change == true && mounted) {
      afficherMessage(
        context,
        membre == null ? 'Membre ajouté' : 'Membre modifié',
      );
      _recharger();
    }
  }

  // Confirmation, puis suppression
  Future<void> _supprimer(FamilleMembre m) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer ce membre ?'),
        content: Text('Voulez-vous vraiment supprimer ${m.nomComplet} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirme != true) return;

    try {
      await ApiService.supprimerMembre(m.id);
      if (!mounted) return;
      afficherMessage(context, 'Membre supprimé');
      _recharger();
    } on ApiException catch (e) {
      if (!mounted) return;
      afficherMessage(context, e.message);
    }
  }

  // Fiche détaillée en bas de l'écran
  void _details(FamilleMembre m) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: carte,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Photo(source: m.image, largeur: 110, hauteur: 110),
            ),
            const SizedBox(height: 12),
            Text(
              m.nomComplet,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(m.parente, style: const TextStyle(color: texteDoux)),
            const SizedBox(height: 16),
            _Ligne(
              icone: Icons.cake_outlined,
              titre: 'Date de naissance',
              valeur: m.dateNaissance,
            ),
            _Ligne(
              icone: Icons.place_outlined,
              titre: 'Lieu de naissance',
              valeur: m.lieuNaissance,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      _supprimer(m);
                    },
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Supprimer'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      _ouvrirFormulaire(membre: m);
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Modifier'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _carte(FamilleMembre m) {
    return Material(
      color: carte,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _details(m),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Photo(source: m.image, largeur: 64, hauteur: 64),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      m.nomComplet,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: principale.withAlpha(50),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            m.parente,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            m.dateNaissance,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: texteDoux,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: texteDoux),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _ouvrirFormulaire(),
        backgroundColor: principale,
        foregroundColor: Colors.black,
        icon: const Icon(Icons.person_add),
        label: const Text('Ajouter'),
      ),
      body: FutureBuilder<List<FamilleMembre>>(
        future: _futur,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${snap.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _recharger,
                      child: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            );
          }

          final membres = snap.data!;
          return RefreshIndicator(
            onRefresh: _recharger,
            child: membres.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 120),
                      Center(
                        child: Text('Aucun membre. Appuyez sur « Ajouter ».'),
                      ),
                    ],
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    // espace en bas pour que le bouton ne cache pas une carte
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    itemCount: membres.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) => _carte(membres[i]),
                  ),
          );
        },
      ),
    );
  }
}

class _Ligne extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String valeur;
  const _Ligne({
    required this.icone,
    required this.titre,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icone, color: texteDoux, size: 20),
          const SizedBox(width: 12),
          Text(titre, style: const TextStyle(color: texteDoux)),
          const Spacer(),
          Text(valeur, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
