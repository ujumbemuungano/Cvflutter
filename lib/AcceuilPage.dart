import 'package:eugy_cv/ApiExeption.dart';
import 'package:eugy_cv/Donnees.dart';
import 'package:eugy_cv/Photo.dart';
import 'package:eugy_cv/theme.dart';
import 'package:flutter/material.dart';



class AccueilPage extends StatelessWidget {
  final Future<Etudiant?> etudiant;
  const AccueilPage({super.key, required this.etudiant});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Carte d'en-tête : photo, nom (depuis l'API), profil
        Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: marine,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: const Photo(
                  source: Donnees.photo,
                  largeur: 96,
                  hauteur: 96,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FutureBuilder<Etudiant?>(
                      future: etudiant,
                      builder: (context, snap) => Text(
                        snap.data?.nomComplet ?? Donnees.nomParDefaut,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      Donnees.profil,
                      style: TextStyle(color: principale, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const _Section(
          icone: Icons.person_outline,
          titre: 'À propos',
          enfant: Text(
            Donnees.apropos,
            style: TextStyle(height: 1.5, color: texteDoux),
          ),
        ),
        const _Section(
          icone: Icons.school_outlined,
          titre: 'Formation',
          enfant: _Etapes(etapes: Donnees.formations),
        ),
        const _Section(
          icone: Icons.work_outline,
          titre: 'Expériences',
          enfant: _Etapes(etapes: Donnees.experiences),
        ),
        const _Section(
          icone: Icons.code,
          titre: 'Compétences',
          enfant: _Cercles(valeurs: Donnees.competences),
        ),
        const _Section(
          icone: Icons.translate,
          titre: 'Langues',
          enfant: _Points(valeurs: Donnees.langues),
        ),
        _Section(
          icone: Icons.interests_outlined,
          titre: 'Centres d\'intérêt',
          enfant: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final i in Donnees.interets)
                Chip(
                  label: Text(i),
                  backgroundColor: champ,
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Carte blanche avec un titre et une icône.
class _Section extends StatelessWidget {
  final IconData icone;
  final String titre;
  final Widget enfant;
  const _Section({
    required this.icone,
    required this.titre,
    required this.enfant,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: carte,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x14000000)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: principale.withAlpha(50),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icone, size: 20, color: marine),
              ),
              const SizedBox(width: 10),
              Text(
                titre,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 14),
          enfant,
        ],
      ),
    );
  }
}

/// Liste d'étapes (formation, expériences) avec une barre orange à gauche.
class _Etapes extends StatelessWidget {
  final List<Etape> etapes;
  const _Etapes({required this.etapes});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < etapes.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i < etapes.length - 1 ? 16 : 0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: principale,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: champ,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            etapes[i].periode,
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          etapes[i].titre,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          etapes[i].lieu,
                          style: const TextStyle(color: texteDoux),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          etapes[i].detail,
                          style: const TextStyle(
                              color: texteDoux, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Compétences : un cercle de progression par compétence.
class _Cercles extends StatelessWidget {
  final Map<String, double> valeurs;
  const _Cercles({required this.valeurs});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        for (final e in valeurs.entries)
          SizedBox(
            width: 84,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        value: e.value,
                        strokeWidth: 6,
                        color: principale,
                        backgroundColor: champ,
                      ),
                    ),
                    Text(
                      '${(e.value * 100).round()}%',
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  e.key,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Langues : 5 points, remplis selon le niveau.
class _Points extends StatelessWidget {
  final Map<String, double> valeurs;
  const _Points({required this.valeurs});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final e in valeurs.entries)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(child: Text(e.key)),
                for (var i = 0; i < 5; i++)
                  Container(
                    width: 14,
                    height: 14,
                    margin: const EdgeInsets.only(left: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < (e.value * 5).round() ? principale : champ,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}