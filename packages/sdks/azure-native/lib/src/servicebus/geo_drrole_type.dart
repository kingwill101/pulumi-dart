import 'package:pulumi/pulumi.dart' as pulumi;

/// GeoDR Role Types
enum GeoDRRoleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primary("Primary"),
  secondary("Secondary");

  static GeoDRRoleType fromValue(String value) => switch (value) {
    "Primary" => .primary,
    "Secondary" => .secondary,
    _ => throw ArgumentError('Unknown GeoDRRoleType value: $value'),
  };
}
