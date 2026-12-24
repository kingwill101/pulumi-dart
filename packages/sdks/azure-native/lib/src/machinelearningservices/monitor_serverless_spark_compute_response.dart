// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monitor serverless spark compute definition.
class const MonitorServerlessSparkComputeResponse({
  /// [Required] The identity scheme leveraged to by the spark jobs running on serverless Spark.
  required final pulumi.Input<dynamic> computeIdentity,

  /// Monitor compute type enum.
  /// Expected value is 'ServerlessSpark'.
  required final pulumi.Input<String> computeType,

  /// [Required] The instance type running the Spark job.
  required final pulumi.Input<String> instanceType,

  /// [Required] The Spark runtime version.
  required final pulumi.Input<String> runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeIdentity': computeIdentity,
      'computeType': computeType,
      'instanceType': instanceType,
      'runtimeVersion': runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeIdentity: pulumi.decodeInput(
        map['computeIdentity'],
        (value) => value,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
