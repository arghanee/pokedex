class Pokemon {
  final String name;
  final String imageUrl;
  final List<String> types;
  final String description;
  final Map<String, int> stats;
  final String ability;
  final List<String> weaknesses;
  final String evolution;
  final String role;
  final List<String> partners;

  Pokemon({
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.description,
    required this.stats,
    required this.ability,
    required this.weaknesses,
    required this.evolution,
    required this.role,
    required this.partners,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      name: json['name'],
      imageUrl: json['imageUrl'],
      types: List<String>.from(json['types']),
      description: json['description'],
      stats: Map<String, int>.from(json['stats']),
      ability: json['ability'],
      weaknesses: List<String>.from(json['weaknesses']),
      evolution: json['evolution'],
      role: json['role'],
      partners: List<String>.from(json['partners']),
    );
  }
}