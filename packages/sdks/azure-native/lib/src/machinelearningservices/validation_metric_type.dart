import 'package:pulumi/pulumi.dart' as pulumi;

/// Metric computation method to use for validation metrics in image tasks.
enum ValidationMetricType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  coco("Coco"),
  voc("Voc"),
  cocoVoc("CocoVoc");

  static ValidationMetricType fromValue(String value) => switch (value) {
    "None" => .none,
    "Coco" => .coco,
    "Voc" => .voc,
    "CocoVoc" => .cocoVoc,
    _ => throw ArgumentError('Unknown ValidationMetricType value: $value'),
  };
}
