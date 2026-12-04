import 'package:eugy_cv/ApiExeption.dart';
import 'package:eugy_cv/Donnees.dart';
import 'package:eugy_cv/Util.dart';
import 'package:eugy_cv/theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';



class ContactPage extends StatelessWidget {
  final Future<Etudiant?> etudiant;
  const ContactPage({super.key, required this.etudiant});

  Future<void> _lancer(BuildContext context, Uri uri) async {
    bool ok = false;
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) {
      afficherMessage(context, 'Impossible d\'ouvrir ce lien');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Etudiant?>(
      future: etudiant,
      builder: (context, snap) {
        final e = snap.data;
        // Téléphone et adresse depuis l'API ; sinon valeurs de secours
        final tel =
            (e != null && e.telephone.isNotEmpty) ? e.telephone : '+243000000000';
        final adresse = (e != null && e.adresse.isNotEmpty)
            ? e.adresse
            : 'Votre ville, Votre pays';

        final items = <_Item>[
          _Item(Icons.phone, 'Appeler', tel, const Color(0xFF2E9E5B),
              Uri(scheme: 'tel', path: tel)),
          _Item(Icons.mail, 'E-mail', Donnees.email, const Color(0xFFE5484D),
              Uri(scheme: 'mailto', path: Donnees.email)),
          _Item(Icons.place, 'Adresse', adresse, const Color(0xFFF08A24), null),
          _Item(Icons.work, 'LinkedIn', Donnees.linkedin,
              const Color(0xFF2F6FED), Uri.parse(Donnees.linkedin)),
          _Item(Icons.terminal, 'GitHub', Donnees.github,
              const Color(0xFF7C4DFF), Uri.parse(Donnees.github)),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Text(
                'Restons en contact : appuyez sur une carte.',
                style: TextStyle(color: texteDoux),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.05,
                ),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final it = items[i];
                  return Material(
                    color: carte,
                    borderRadius: BorderRadius.circular(22),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap:
                          it.uri == null ? null : () => _lancer(context, it.uri!),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: it.couleur.withAlpha(35),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(it.icone, color: it.couleur),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  it.titre,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  it.valeur,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: texteDoux, fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Item {
  final IconData icone;
  final String titre;
  final String valeur;
  final Color couleur;
  final Uri? uri;
  const _Item(this.icone, this.titre, this.valeur, this.couleur, this.uri);
}