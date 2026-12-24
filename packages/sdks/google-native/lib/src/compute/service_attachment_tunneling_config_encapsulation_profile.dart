import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the encapsulation protocol and what metadata to include in incoming encapsulated packet headers.
enum ServiceAttachmentTunnelingConfigEncapsulationProfile(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  geneveSecurityV1("GENEVE_SECURITY_V1"),
  unspecifiedEncapsulationProfile("UNSPECIFIED_ENCAPSULATION_PROFILE");

  static ServiceAttachmentTunnelingConfigEncapsulationProfile fromValue(
    String value,
  ) => switch (value) {
    "GENEVE_SECURITY_V1" => .geneveSecurityV1,
    "UNSPECIFIED_ENCAPSULATION_PROFILE" => .unspecifiedEncapsulationProfile,
    _ => throw ArgumentError(
      'Unknown ServiceAttachmentTunnelingConfigEncapsulationProfile value: $value',
    ),
  };
}
