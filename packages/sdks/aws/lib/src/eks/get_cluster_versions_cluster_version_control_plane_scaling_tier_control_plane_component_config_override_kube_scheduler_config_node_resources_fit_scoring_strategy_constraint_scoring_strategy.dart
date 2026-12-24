import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFitScoringStrategyConstraintScoringStrategy({
  required final pulumi.Input<List<String>> allowedValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedValues': allowedValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
