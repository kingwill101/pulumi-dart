import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning state of the private link service connection. Valid values are Updating, Deleting, Failed, Succeeded, Incomplete, or Canceled.
enum PrivateLinkServiceConnectionProvisioningState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  updating("Updating"),
  deleting("Deleting"),
  failed("Failed"),
  succeeded("Succeeded"),
  incomplete("Incomplete"),
  canceled("Canceled");

  static PrivateLinkServiceConnectionProvisioningState fromValue(
    String value,
  ) => switch (value) {
    "Updating" => .updating,
    "Deleting" => .deleting,
    "Failed" => .failed,
    "Succeeded" => .succeeded,
    "Incomplete" => .incomplete,
    "Canceled" => .canceled,
    _ => throw ArgumentError(
      'Unknown PrivateLinkServiceConnectionProvisioningState value: $value',
    ),
  };
}
