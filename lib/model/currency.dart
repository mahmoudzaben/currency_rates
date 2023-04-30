class Currency {
  final String code;
  final String description;
  final String image;

  const Currency(
      {required this.code, required this.description, required this.image});

  Currency.fromJson(json)
      : code = json['Code'],
        description = json['Description'],
        image = json['Image'];

  Map<String, dynamic> toJson() => {
        'Code': code,
        'Description': description,
        'Image': image,
      };

  static List<Currency> defaultCurrencyItems() {
    List<Currency> currencies = [
      const Currency(
          code: 'USD', description: 'United States Dollar', image: 'us.svg'),
      const Currency(code: 'EUR', description: 'Euro', image: 'eu.svg')
    ];
    return currencies;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Currency &&
          runtimeType == other.runtimeType &&
          hashCode == other.hashCode;

  @override
  int get hashCode =>
      Object.hash(code.hashCode, description.hashCode, image.hashCode);

  @override
  String toString() {
    return '$code - $description';
  }
}
