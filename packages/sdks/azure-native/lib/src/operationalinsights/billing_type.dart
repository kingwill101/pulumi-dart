import 'package:pulumi/pulumi.dart' as pulumi;

/// The cluster's billing type.
enum BillingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCluster("Cluster"),
  valueWorkspaces("Workspaces");

  static BillingType fromValue(String value) => switch (value) {
    "Cluster" => .valueCluster,
    "Workspaces" => .valueWorkspaces,
    _ => throw ArgumentError('Unknown BillingType value: $value'),
  };
}
