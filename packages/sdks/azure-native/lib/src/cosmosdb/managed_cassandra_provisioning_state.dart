import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the resource at the time the operation was called.
enum ManagedCassandraProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreating("Creating"),
  valueUpdating("Updating"),
  valueDeleting("Deleting"),
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled");

  static ManagedCassandraProvisioningState fromValue(String value) =>
      switch (value) {
        "Creating" => .valueCreating,
        "Updating" => .valueUpdating,
        "Deleting" => .valueDeleting,
        "Succeeded" => .valueSucceeded,
        "Failed" => .valueFailed,
        "Canceled" => .valueCanceled,
        _ => throw ArgumentError(
          'Unknown ManagedCassandraProvisioningState value: $value',
        ),
      };
}
