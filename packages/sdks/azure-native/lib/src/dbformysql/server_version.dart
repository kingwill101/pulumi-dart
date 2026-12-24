import 'package:pulumi/pulumi.dart' as pulumi;

/// Server version.
enum ServerVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value57("5.7"),
  value8021("8.0.21");

  static ServerVersion fromValue(String value) => switch (value) {
    "5.7" => .value57,
    "8.0.21" => .value8021,
    _ => throw ArgumentError('Unknown ServerVersion value: $value'),
  };
}
