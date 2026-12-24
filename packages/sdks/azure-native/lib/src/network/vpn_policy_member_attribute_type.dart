import 'package:pulumi/pulumi.dart' as pulumi;

/// The Vpn Policy member attribute type.
enum VpnPolicyMemberAttributeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCertificateGroupId("CertificateGroupId"),
  valueAADGroupId("AADGroupId"),
  valueRadiusAzureGroupId("RadiusAzureGroupId");

  static VpnPolicyMemberAttributeType fromValue(String value) =>
      switch (value) {
        "CertificateGroupId" => .valueCertificateGroupId,
        "AADGroupId" => .valueAADGroupId,
        "RadiusAzureGroupId" => .valueRadiusAzureGroupId,
        _ => throw ArgumentError(
          'Unknown VpnPolicyMemberAttributeType value: $value',
        ),
      };
}
