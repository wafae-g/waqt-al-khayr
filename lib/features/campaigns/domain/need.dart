class Need {
  final String id;
  final String name;
  final String unit;
  final int targetQuantity;
  final int collectedQuantity;

  const Need({
    required this.id,
    required this.name,
    required this.unit,
    required this.targetQuantity,
    this.collectedQuantity = 0,
  });

  double get progress => targetQuantity == 0
      ? 0
      : (collectedQuantity / targetQuantity).clamp(0.0, 1.0);

  factory Need.fromMap(String id, Map<String, dynamic> data) {
    return Need(
      id: id,
      name: data['name'] as String? ?? '',
      unit: data['unit'] as String? ?? '',
      targetQuantity: (data['targetQuantity'] as num?)?.toInt() ?? 0,
      collectedQuantity: (data['collectedQuantity'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'unit': unit,
        'targetQuantity': targetQuantity,
        'collectedQuantity': collectedQuantity,
      };
}