import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated: use `management` instead Enables automatic control plane management.
enum ServiceMeshMembershipSpecControlPlaneGkehubV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  controlPlaneManagementUnspecified("CONTROL_PLANE_MANAGEMENT_UNSPECIFIED"),
  automatic("AUTOMATIC"),
  manual("MANUAL");

  static ServiceMeshMembershipSpecControlPlaneGkehubV1alpha fromValue(
    String value,
  ) => switch (value) {
    "CONTROL_PLANE_MANAGEMENT_UNSPECIFIED" =>
      .controlPlaneManagementUnspecified,
    "AUTOMATIC" => .automatic,
    "MANUAL" => .manual,
    _ => throw ArgumentError(
      'Unknown ServiceMeshMembershipSpecControlPlaneGkehubV1alpha value: $value',
    ),
  };
}
