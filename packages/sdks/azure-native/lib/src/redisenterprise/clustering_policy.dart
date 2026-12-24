import 'package:pulumi/pulumi.dart' as pulumi;

/// Clustering policy - default is OSSCluster. This property can be updated only if the current value is NoCluster. If the value is OSSCluster or EnterpriseCluster, it cannot be updated without deleting the database.
enum ClusteringPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enterpriseCluster("EnterpriseCluster"),
  oSSCluster("OSSCluster"),
  noCluster("NoCluster");

  static ClusteringPolicy fromValue(String value) => switch (value) {
    "EnterpriseCluster" => .enterpriseCluster,
    "OSSCluster" => .oSSCluster,
    "NoCluster" => .noCluster,
    _ => throw ArgumentError('Unknown ClusteringPolicy value: $value'),
  };
}
