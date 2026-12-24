import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate Source.
enum CertificateSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManaged("Managed"),
  valueKeyVault("KeyVault"),
  valueCustom("Custom"),
  valueBuiltIn("BuiltIn");

  static CertificateSource fromValue(String value) => switch (value) {
    "Managed" => .valueManaged,
    "KeyVault" => .valueKeyVault,
    "Custom" => .valueCustom,
    "BuiltIn" => .valueBuiltIn,
    _ => throw ArgumentError('Unknown CertificateSource value: $value'),
  };
}
