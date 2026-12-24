import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the partner configuration.
enum PartnerConfigurationProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreating("Creating"),
  valueUpdating("Updating"),
  valueDeleting("Deleting"),
  valueSucceeded("Succeeded"),
  valueCanceled("Canceled"),
  valueFailed("Failed");

  static PartnerConfigurationProvisioningState fromValue(String value) =>
      switch (value) {
        "Creating" => .valueCreating,
        "Updating" => .valueUpdating,
        "Deleting" => .valueDeleting,
        "Succeeded" => .valueSucceeded,
        "Canceled" => .valueCanceled,
        "Failed" => .valueFailed,
        _ => throw ArgumentError(
          'Unknown PartnerConfigurationProvisioningState value: $value',
        ),
      };
}
