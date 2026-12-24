import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The on prem cluster's type.
enum OnPremClusterClusterTypeGkehubV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clustertypeUnspecified("CLUSTERTYPE_UNSPECIFIED"),
  bootstrap("BOOTSTRAP"),
  hybrid("HYBRID"),
  standalone("STANDALONE"),
  user("USER");

  static OnPremClusterClusterTypeGkehubV1beta1 fromValue(String value) =>
      switch (value) {
        "CLUSTERTYPE_UNSPECIFIED" => .clustertypeUnspecified,
        "BOOTSTRAP" => .bootstrap,
        "HYBRID" => .hybrid,
        "STANDALONE" => .standalone,
        "USER" => .user,
        _ => throw ArgumentError(
          'Unknown OnPremClusterClusterTypeGkehubV1beta1 value: $value',
        ),
      };
}
