import 'package:pulumi/pulumi.dart' as pulumi;

/// Built-in node pools of EKS Auto Mode. For more details see: https://docs.aws.amazon.com/eks/latest/userguide/set-builtin-node-pools.html
enum ClusterNodePools(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  system("system"),
  generalPurpose("general-purpose");

  static ClusterNodePools fromValue(String value) => switch (value) {
    "system" => .system,
    "general-purpose" => .generalPurpose,
    _ => throw ArgumentError('Unknown ClusterNodePools value: $value'),
  };
}
