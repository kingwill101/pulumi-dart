import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of this particular SKU.
enum Tier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static Tier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown Tier value: $value'),
  };
}
