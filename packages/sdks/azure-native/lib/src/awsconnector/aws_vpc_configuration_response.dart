// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AwsVpcConfiguration
class const AwsVpcConfigurationResponse({
  /// Whether the task's elastic network interface receives a public IP address. The default value is ``DISABLED``.
  final pulumi.Input<String?>? assignPublicIp,

  /// The IDs of the security groups associated with the task or service. If you don't specify a security group, the default security group for the VPC is used. There's a limit of 5 security groups that can be specified per ``AwsVpcConfiguration``.  All specified security groups must be from the same VPC.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The IDs of the subnets associated with the task or service. There's a limit of 16 subnets that can be specified per ``AwsVpcConfiguration``.  All specified subnets must be from the same VPC.
  final pulumi.Input<List<String>?>? subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignPublicIp': ?assignPublicIp,
      'securityGroups': ?securityGroups,
      'subnets': ?subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignPublicIp: pulumi.decodeOptionalInput(
        map['assignPublicIp'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
