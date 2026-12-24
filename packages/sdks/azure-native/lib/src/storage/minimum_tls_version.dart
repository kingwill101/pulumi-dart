import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the minimum TLS version to be permitted on requests to storage. The default interpretation is TLS 1.0 for this property. Minimum TLS version 1.3 version is not supported.
enum MinimumTlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTLS10("TLS1_0"),
  valueTLS11("TLS1_1"),
  valueTLS12("TLS1_2"),
  valueTLS13("TLS1_3");

  static MinimumTlsVersion fromValue(String value) => switch (value) {
    "TLS1_0" => .valueTLS10,
    "TLS1_1" => .valueTLS11,
    "TLS1_2" => .valueTLS12,
    "TLS1_3" => .valueTLS13,
    _ => throw ArgumentError('Unknown MinimumTlsVersion value: $value'),
  };
}
