import 'package:pulumi/pulumi.dart' as pulumi;

/// Enables automatic Service Mesh management.
enum ServiceMeshMembershipSpecManagement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managementUnspecified("MANAGEMENT_UNSPECIFIED"),
  managementAutomatic("MANAGEMENT_AUTOMATIC"),
  managementManual("MANAGEMENT_MANUAL");

  static ServiceMeshMembershipSpecManagement fromValue(String value) =>
      switch (value) {
        "MANAGEMENT_UNSPECIFIED" => .managementUnspecified,
        "MANAGEMENT_AUTOMATIC" => .managementAutomatic,
        "MANAGEMENT_MANUAL" => .managementManual,
        _ => throw ArgumentError(
          'Unknown ServiceMeshMembershipSpecManagement value: $value',
        ),
      };
}
