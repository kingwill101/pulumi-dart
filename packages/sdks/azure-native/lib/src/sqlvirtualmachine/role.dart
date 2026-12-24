import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica Role in availability group.
enum Role(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primary("Primary"),
  secondary("Secondary");

  static Role fromValue(String value) => switch (value) {
    "Primary" => .primary,
    "Secondary" => .secondary,
    _ => throw ArgumentError('Unknown Role value: $value'),
  };
}
