import 'package:pulumi/pulumi.dart' as pulumi;

/// Selected type of domain control validation for managed certificates.
enum ManagedCertificateDomainControlValidation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCNAME("CNAME"),
  valueHTTP("HTTP"),
  valueTXT("TXT");

  static ManagedCertificateDomainControlValidation fromValue(String value) =>
      switch (value) {
        "CNAME" => .valueCNAME,
        "HTTP" => .valueHTTP,
        "TXT" => .valueTXT,
        _ => throw ArgumentError(
          'Unknown ManagedCertificateDomainControlValidation value: $value',
        ),
      };
}
