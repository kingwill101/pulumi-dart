import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope of interconnect group resource.
enum InterconnectGroupScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  infiniBand("InfiniBand");

  static InterconnectGroupScope fromValue(String value) => switch (value) {
    "None" => .none,
    "InfiniBand" => .infiniBand,
    _ => throw ArgumentError('Unknown InterconnectGroupScope value: $value'),
  };
}
