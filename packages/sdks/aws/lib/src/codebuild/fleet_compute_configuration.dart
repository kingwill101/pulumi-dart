// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetComputeConfiguration({
  /// Amount of disk space of the instance type included in the fleet.
  final pulumi.Input<int?>? disk,

  /// EC2 instance type to be launched in the fleet. Specify only if `computeType` is set to `CUSTOM_INSTANCE_TYPE`. See [Supported instance families](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html#environment-reserved-capacity.instance-types).
  final pulumi.Input<String?>? instanceType,

  /// Machine type of the instance type included in the fleet. Valid values: `GENERAL`, `NVME`. Specify only if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE`.
  final pulumi.Input<String?>? machineType,

  /// Amount of memory of the instance type included in the fleet. Specify only if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE`.
  final pulumi.Input<int?>? memory,

  /// Number of vCPUs of the instance type included in the fleet. Specify only if `computeType` is set to `ATTRIBUTE_BASED_COMPUTE`.
  final pulumi.Input<int?>? vcpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disk': ?disk,
      'instanceType': ?instanceType,
      'machineType': ?machineType,
      'memory': ?memory,
      'vcpu': ?vcpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disk: pulumi.decodeOptionalInput(map['disk'], pulumi.decodeInt),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      vcpu: pulumi.decodeOptionalInput(map['vcpu'], pulumi.decodeInt),
    );
  }
}
