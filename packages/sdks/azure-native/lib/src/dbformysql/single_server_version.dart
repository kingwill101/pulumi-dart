import 'package:pulumi/pulumi.dart' as pulumi;

/// Server version.
enum SingleServerVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value56("5.6"),
  value57("5.7"),
  value80("8.0");

  static SingleServerVersion fromValue(String value) => switch (value) {
    "5.6" => .value56,
    "5.7" => .value57,
    "8.0" => .value80,
    _ => throw ArgumentError('Unknown SingleServerVersion value: $value'),
  };
}
