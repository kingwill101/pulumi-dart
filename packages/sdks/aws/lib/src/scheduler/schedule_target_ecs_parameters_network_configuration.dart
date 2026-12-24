// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetEcsParametersNetworkConfiguration({
  /// Specifies whether the task's elastic network interface receives a public IP address. This attribute is a boolean type, where `true` maps to `ENABLED` and `false` to `DISABLED`. You can specify `true` only when the `launchType` is set to `FARGATE`.
  final pulumi.Input<bool?>? assignPublicIp,

  /// Set of 1 to 5 Security Group ID-s to be associated with the task. These security groups must all be in the same VPC.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Set of 1 to 16 subnets to be associated with the task. These subnets must all be in the same VPC.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignPublicIp': ?assignPublicIp,
      'securityGroups': ?securityGroups,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignPublicIp: pulumi.decodeOptionalInput(
        map['assignPublicIp'],
        pulumi.decodeBool,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
