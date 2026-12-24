import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning status field
enum ProviderStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  succeeded("Succeeded"),
  launching("Launching"),
  updating("Updating"),
  deleting("Deleting"),
  deleted("Deleted"),
  failed("Failed");

  static ProviderStatus fromValue(String value) => switch (value) {
    "Succeeded" => .succeeded,
    "Launching" => .launching,
    "Updating" => .updating,
    "Deleting" => .deleting,
    "Deleted" => .deleted,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown ProviderStatus value: $value'),
  };
}
