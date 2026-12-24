import 'package:pulumi/pulumi.dart' as pulumi;

/// Designation of hub resource allocation (Pooled or Reserved)
enum Designation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pooled("Pooled"),
  reserved("Reserved");

  static Designation fromValue(String value) => switch (value) {
    "Pooled" => .pooled,
    "Reserved" => .reserved,
    _ => throw ArgumentError('Unknown Designation value: $value'),
  };
}
