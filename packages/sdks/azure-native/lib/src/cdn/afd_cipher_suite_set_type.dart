import 'package:pulumi/pulumi.dart' as pulumi;

/// cipher suite set type that will be used for Https
enum AfdCipherSuiteSetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customized("Customized"),
  tLS102019("TLS10_2019"),
  tLS122022("TLS12_2022"),
  tLS122023("TLS12_2023");

  static AfdCipherSuiteSetType fromValue(String value) => switch (value) {
    "Customized" => .customized,
    "TLS10_2019" => .tLS102019,
    "TLS12_2022" => .tLS122022,
    "TLS12_2023" => .tLS122023,
    _ => throw ArgumentError('Unknown AfdCipherSuiteSetType value: $value'),
  };
}
