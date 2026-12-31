class UserProfile {
  // Attributi
  final String id;
  final String username;
  final DateTime birthdate;
  final String? avatarUrl;

  // Costruttore
  UserProfile({
    required this.id,
    required this.username,
    required this.birthdate,
    this.avatarUrl
  });

  // Metodo getter che calcola l'eta' attuale dell'utente
  int get age {
    final today = DateTime.now();
    int age = today.year - birthdate.year;
    // Verifica se il compleanno e' gia' passato
    if (today.month < birthdate.month || (today.month == birthdate.month && today.day < birthdate.day)) {
      age--;
    }
    return age;
  }

  // Metodo per recuperare i dati da Supabase e convertirli in oggetti
  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'], 
      username: map['username'], 
      birthdate: DateTime.parse(map['birthdate']),
      avatarUrl: map['avatar_url'],
    );
  }

  // Metodo per salvare e aggiornare i dati su Supabase
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'birthdate': birthdate.toIso8601String(),
      'avatar_url': avatarUrl,
    };
  }
}