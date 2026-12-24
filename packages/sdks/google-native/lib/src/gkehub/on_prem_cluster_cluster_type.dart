import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The on prem cluster's type.
enum OnPremClusterClusterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clustertypeUnspecified("CLUSTERTYPE_UNSPECIFIED"),
  bootstrap("BOOTSTRAP"),
  hybrid("HYBRID"),
  standalone("STANDALONE"),
  user("USER");

  static OnPremClusterClusterType fromValue(String value) => switch (value) {
    "CLUSTERTYPE_UNSPECIFIED" => .clustertypeUnspecified,
    "BOOTSTRAP" => .bootstrap,
    "HYBRID" => .hybrid,
    "STANDALONE" => .standalone,
    "USER" => .user,
    _ => throw ArgumentError('Unknown OnPremClusterClusterType value: $value'),
  };
}
