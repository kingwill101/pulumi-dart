import 'package:pulumi/pulumi.dart' as pulumi;

/// The cluster tier.
enum Tier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremium("Premium");

  static Tier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown Tier value: $value'),
  };
}
