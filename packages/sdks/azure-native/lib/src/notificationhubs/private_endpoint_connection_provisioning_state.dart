import 'package:pulumi/pulumi.dart' as pulumi;

/// State of Private Endpoint Connection.
enum PrivateEndpointConnectionProvisioningState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  succeeded("Succeeded"),
  creating("Creating"),
  updating("Updating"),
  updatingByProxy("UpdatingByProxy"),
  deleting("Deleting"),
  deletingByProxy("DeletingByProxy"),
  deleted("Deleted");

  static PrivateEndpointConnectionProvisioningState fromValue(String value) =>
      switch (value) {
        "Unknown" => .unknown,
        "Succeeded" => .succeeded,
        "Creating" => .creating,
        "Updating" => .updating,
        "UpdatingByProxy" => .updatingByProxy,
        "Deleting" => .deleting,
        "DeletingByProxy" => .deletingByProxy,
        "Deleted" => .deleted,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointConnectionProvisioningState value: $value',
        ),
      };
}
