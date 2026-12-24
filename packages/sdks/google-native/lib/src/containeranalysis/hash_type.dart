import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of hash that was performed.
enum HashType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  sha256("SHA256");

  static HashType fromValue(String value) => switch (value) {
    "NONE" => .none,
    "SHA256" => .sha256,
    _ => throw ArgumentError('Unknown HashType value: $value'),
  };
}
