import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate product type.
enum CertificateProductType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardDomainValidatedSsl("StandardDomainValidatedSsl"),
  valueStandardDomainValidatedWildCardSsl("StandardDomainValidatedWildCardSsl");

  static CertificateProductType fromValue(String value) => switch (value) {
    "StandardDomainValidatedSsl" => .valueStandardDomainValidatedSsl,
    "StandardDomainValidatedWildCardSsl" =>
      .valueStandardDomainValidatedWildCardSsl,
    _ => throw ArgumentError('Unknown CertificateProductType value: $value'),
  };
}
