import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed instance side link role
enum LinkRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimary("Primary"),
  valueSecondary("Secondary");

  static LinkRole fromValue(String value) => switch (value) {
    "Primary" => .valuePrimary,
    "Secondary" => .valueSecondary,
    _ => throw ArgumentError('Unknown LinkRole value: $value'),
  };
}
