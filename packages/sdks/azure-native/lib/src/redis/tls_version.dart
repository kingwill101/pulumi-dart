import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional: requires clients to use a specified TLS version (or higher) to connect (e,g, '1.0', '1.1', '1.2')
enum TlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource10("1.0"),
  resource11("1.1"),
  resource12("1.2");

  static TlsVersion fromValue(String value) => switch (value) {
    "1.0" => .resource10,
    "1.1" => .resource11,
    "1.2" => .resource12,
    _ => throw ArgumentError('Unknown TlsVersion value: $value'),
  };
}
