class MTGCard {
  final String name;
  final String? manaCost;
  final String? typeLine;
  final String? oracleText;
  final String? imageUrl;
  final String? setName;
  final String? collectorNumber;

  const MTGCard({
    required this.name,
    this.manaCost,
    this.typeLine,
    this.oracleText,
    this.imageUrl,
    this.setName,
    this.collectorNumber,
  });

  factory MTGCard.fromJson(Map<String, dynamic> json) {
    return MTGCard(
      name: json['name'],
      manaCost: json['mana_cost'],
      typeLine: json['type_line'],
      oracleText: json['oracle_text'],
      imageUrl: json['image_uris']?['normal'],
      setName: json['set_name'],
      collectorNumber: json['collector_number'],
    );
  }
}
