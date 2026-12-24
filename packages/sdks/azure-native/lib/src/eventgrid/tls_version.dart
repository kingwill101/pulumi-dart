import 'package:pulumi/pulumi.dart' as pulumi;

/// Minimum TLS version that should be supported by webhook endpoint
enum TlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value10("1.0"),
  value11("1.1"),
  value12("1.2");

  static TlsVersion fromValue(String value) => switch (value) {
    "1.0" => .value10,
    "1.1" => .value11,
    "1.2" => .value12,
    _ => throw ArgumentError('Unknown TlsVersion value: $value'),
  };
}
