// Informations du CV de Eugénie qui ne viennent pas de l'API.

class Etape {
  final String titre;
  final String lieu;
  final String periode;
  final String detail;
  const Etape(this.titre, this.lieu, this.periode, this.detail);
}

class Donnees {
  // Affiché si l'API ne répond pas
  static const nomParDefaut = 'Eugénie Ujumbe Muungano';

  static const profil = 'Étudiante en informatique et gestion — Goma, RDC';
  static const photo = 'assets/images/moi.jpg';
  static const apropos =
      'Étudiante à l\'ISIG de Goma, sérieuse, ponctuelle, dynamique et motivée. '
      'J\'aime le travail en équipe, la communication et j\'ai une grande '
      'capacité d\'adaptation.';

  static const formations = [
    Etape(
      'Étudiante en informatique et gestion',
      'ISIG – Institut Supérieur d\'Informatique et de Gestion de Goma',
      '2024 – à ce jour',
      'Formation supérieure en informatique et gestion.',
    ),
    Etape(
      'Diplôme d\'État',
      'Institut Saint Marc, Goma',
      'Études secondaires',
      'Fin des études secondaires.',
    ),
  ];

  static const experiences = [
    Etape(
      'Formations et séminaires',
      'Renforcement des capacités',
      'Plusieurs sessions',
      'Participation à plusieurs formations et séminaires.',
    ),
    Etape(
      'Développement personnel, leadership, entrepreneuriat',
      'Formations suivies',
      'Plusieurs sessions',
      'Formations sur le développement personnel, le leadership et l\'entrepreneuriat.',
    ),
    Etape(
      'Informatique et bureautique',
      'Formations suivies',
      'Plusieurs sessions',
      'Formations en informatique et en bureautique.',
    ),
    Etape(
      'Expérience associative',
      'Associations',
      'Travaux en équipe',
      'Participation à la vie associative et à des travaux en équipe.',
    ),
  ];

  // nom -> niveau de 0 à 1 (à ajuster à votre guise)
  static const competences = {
    'Word': 0.8,
    'Excel': 0.8,
    'Communication': 0.8,
    'Esprit d\'équipe': 0.8,
    'Adaptation rapide': 0.8,
  };

  static const langues = {'Français': 0.95, 'Swahili': 0.95, 'Anglais': 0.3};

  static const interets = [
    'Lecture',
    'Musique',
    'Formations',
    'Nouvelles technologies',
  ];

  // Contacts (le téléphone et l'adresse viennent de l'API)
  // À COMPLÉTER : mettez votre vrai e-mail
  static const email = 'eugenie@exemple.com';
  static const linkedin = 'https://www.linkedin.com/in/votre-profil';
  static const github = 'https://github.com/votre-compte';
}
