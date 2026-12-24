import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum CertificateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aMAZONISSUED("AMAZON_ISSUED"),
  iMPORTED("IMPORTED"),
  pRIVATE("PRIVATE");

  static CertificateType fromValue(String value) => switch (value) {
    "AMAZON_ISSUED" => .aMAZONISSUED,
    "IMPORTED" => .iMPORTED,
    "PRIVATE" => .pRIVATE,
    _ => throw ArgumentError('Unknown CertificateType value: $value'),
  };
}
