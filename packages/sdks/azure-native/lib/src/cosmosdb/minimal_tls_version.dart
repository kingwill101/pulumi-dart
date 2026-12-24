import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the minimum allowed Tls version. The default value is Tls 1.2. Cassandra and Mongo APIs only work with Tls 1.2.
enum MinimalTlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTls("Tls"),
  valueTls11("Tls11"),
  valueTls12("Tls12");

  static MinimalTlsVersion fromValue(String value) => switch (value) {
    "Tls" => .valueTls,
    "Tls11" => .valueTls11,
    "Tls12" => .valueTls12,
    _ => throw ArgumentError('Unknown MinimalTlsVersion value: $value'),
  };
}
