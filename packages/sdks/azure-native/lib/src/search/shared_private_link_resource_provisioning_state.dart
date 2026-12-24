import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning state of the shared private link resource. Valid values are Updating, Deleting, Failed, Succeeded or Incomplete.
enum SharedPrivateLinkResourceProvisioningState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  updating("Updating"),
  deleting("Deleting"),
  failed("Failed"),
  succeeded("Succeeded"),
  incomplete("Incomplete");

  static SharedPrivateLinkResourceProvisioningState fromValue(String value) =>
      switch (value) {
        "Updating" => .updating,
        "Deleting" => .deleting,
        "Failed" => .failed,
        "Succeeded" => .succeeded,
        "Incomplete" => .incomplete,
        _ => throw ArgumentError(
          'Unknown SharedPrivateLinkResourceProvisioningState value: $value',
        ),
      };
}
