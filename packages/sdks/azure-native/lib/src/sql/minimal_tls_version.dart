import 'package:pulumi/pulumi.dart' as pulumi;

/// Minimal TLS version. Allowed values: 'None', 1.0', '1.1', '1.2', '1.3'
enum MinimalTlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  value10("1.0"),
  value11("1.1"),
  value12("1.2"),
  value13("1.3");

  static MinimalTlsVersion fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "1.0" => .value10,
    "1.1" => .value11,
    "1.2" => .value12,
    "1.3" => .value13,
    _ => throw ArgumentError('Unknown MinimalTlsVersion value: $value'),
  };
}
