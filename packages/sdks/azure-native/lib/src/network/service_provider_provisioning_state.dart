import 'package:pulumi/pulumi.dart' as pulumi;

/// The ServiceProviderProvisioningState state of the resource.
enum ServiceProviderProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotProvisioned("NotProvisioned"),
  valueProvisioning("Provisioning"),
  valueProvisioned("Provisioned"),
  valueDeprovisioning("Deprovisioning");

  static ServiceProviderProvisioningState fromValue(String value) =>
      switch (value) {
        "NotProvisioned" => .valueNotProvisioned,
        "Provisioning" => .valueProvisioning,
        "Provisioned" => .valueProvisioned,
        "Deprovisioning" => .valueDeprovisioning,
        _ => throw ArgumentError(
          'Unknown ServiceProviderProvisioningState value: $value',
        ),
      };
}
