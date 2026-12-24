import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how TLS certificates are obtained.
enum TlsValidationContextValidationSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  invalid("INVALID"),
  usePath("USE_PATH"),
  useSds("USE_SDS");

  static TlsValidationContextValidationSource fromValue(String value) =>
      switch (value) {
        "INVALID" => .invalid,
        "USE_PATH" => .usePath,
        "USE_SDS" => .useSds,
        _ => throw ArgumentError(
          'Unknown TlsValidationContextValidationSource value: $value',
        ),
      };
}
