import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the transitHub.
enum TransitHubState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pendingApproval("PendingApproval"),
  approved("Approved"),
  pendingUpdate("PendingUpdate"),
  active("Active"),
  failed("Failed");

  static TransitHubState fromValue(String value) => switch (value) {
    "PendingApproval" => .pendingApproval,
    "Approved" => .approved,
    "PendingUpdate" => .pendingUpdate,
    "Active" => .active,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown TransitHubState value: $value'),
  };
}
