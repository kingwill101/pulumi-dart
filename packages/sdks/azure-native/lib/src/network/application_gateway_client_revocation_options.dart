import 'package:pulumi/pulumi.dart' as pulumi;

/// Verify client certificate revocation status.
enum ApplicationGatewayClientRevocationOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueOCSP("OCSP");

  static ApplicationGatewayClientRevocationOptions fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "OCSP" => .valueOCSP,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayClientRevocationOptions value: $value',
        ),
      };
}
