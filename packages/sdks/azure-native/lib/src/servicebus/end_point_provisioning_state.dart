import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the Private Endpoint Connection.
enum EndPointProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  creating("Creating"),
  updating("Updating"),
  deleting("Deleting"),
  succeeded("Succeeded"),
  canceled("Canceled"),
  failed("Failed");

  static EndPointProvisioningState fromValue(String value) => switch (value) {
    "Creating" => .creating,
    "Updating" => .updating,
    "Deleting" => .deleting,
    "Succeeded" => .succeeded,
    "Canceled" => .canceled,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown EndPointProvisioningState value: $value'),
  };
}
