import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies workload certificate management.
enum MembershipSpecCertificateManagement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  certificateManagementUnspecified("CERTIFICATE_MANAGEMENT_UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED");

  static MembershipSpecCertificateManagement fromValue(String value) =>
      switch (value) {
        "CERTIFICATE_MANAGEMENT_UNSPECIFIED" =>
          .certificateManagementUnspecified,
        "DISABLED" => .disabled,
        "ENABLED" => .enabled,
        _ => throw ArgumentError(
          'Unknown MembershipSpecCertificateManagement value: $value',
        ),
      };
}
