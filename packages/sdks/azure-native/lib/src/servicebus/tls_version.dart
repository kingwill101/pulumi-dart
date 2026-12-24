import 'package:pulumi/pulumi.dart' as pulumi;

/// The minimum TLS version for the cluster to support, e.g. '1.2'
enum TlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource10("1.0"),
  resource11("1.1"),
  resource12("1.2"),
  resource13("1.3");

  static TlsVersion fromValue(String value) => switch (value) {
    "1.0" => .resource10,
    "1.1" => .resource11,
    "1.2" => .resource12,
    "1.3" => .resource13,
    _ => throw ArgumentError('Unknown TlsVersion value: $value'),
  };
}
