import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameter tier.
enum Tier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  advanced("Advanced"),
  intelligentTiering("Intelligent-Tiering"),
  standard("Standard");

  static Tier fromValue(String value) => switch (value) {
    "Advanced" => .advanced,
    "Intelligent-Tiering" => .intelligentTiering,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown Tier value: $value'),
  };
}
