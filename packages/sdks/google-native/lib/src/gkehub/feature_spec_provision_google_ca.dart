import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. Specifies CA configuration.
enum FeatureSpecProvisionGoogleCa(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  googleCaProvisioningUnspecified("GOOGLE_CA_PROVISIONING_UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED"),
  enabledWithManagedCa("ENABLED_WITH_MANAGED_CA"),
  enabledWithDefaultCa("ENABLED_WITH_DEFAULT_CA");

  static FeatureSpecProvisionGoogleCa fromValue(String value) =>
      switch (value) {
        "GOOGLE_CA_PROVISIONING_UNSPECIFIED" =>
          .googleCaProvisioningUnspecified,
        "DISABLED" => .disabled,
        "ENABLED" => .enabled,
        "ENABLED_WITH_MANAGED_CA" => .enabledWithManagedCa,
        "ENABLED_WITH_DEFAULT_CA" => .enabledWithDefaultCa,
        _ => throw ArgumentError(
          'Unknown FeatureSpecProvisionGoogleCa value: $value',
        ),
      };
}
