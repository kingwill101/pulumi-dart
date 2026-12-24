import 'package:pulumi/pulumi.dart' as pulumi;

/// Get or Set Kind property.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGen2("Gen2");

  static Kind fromValue(String value) => switch (value) {
    "Gen2" => .valueGen2,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
