import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom authentication configuration.
enum BrokerAuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("Custom"),
  serviceAccountToken("ServiceAccountToken"),
  x509("X509");

  static BrokerAuthenticationMethod fromValue(String value) => switch (value) {
    "Custom" => .custom,
    "ServiceAccountToken" => .serviceAccountToken,
    "X509" => .x509,
    _ => throw ArgumentError(
      'Unknown BrokerAuthenticationMethod value: $value',
    ),
  };
}
