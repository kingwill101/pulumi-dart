import 'package:pulumi/pulumi.dart' as pulumi;

/// The distribution shape to which the group converges either proactively or on resize events (depending on the value set in updatePolicy.instanceRedistributionType).
enum DistributionPolicyTargetShapeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("ANY"),
  anySingleZone("ANY_SINGLE_ZONE"),
  balanced("BALANCED"),
  even("EVEN");

  static DistributionPolicyTargetShapeComputeV1 fromValue(String value) =>
      switch (value) {
        "ANY" => .any,
        "ANY_SINGLE_ZONE" => .anySingleZone,
        "BALANCED" => .balanced,
        "EVEN" => .even,
        _ => throw ArgumentError(
          'Unknown DistributionPolicyTargetShapeComputeV1 value: $value',
        ),
      };
}
