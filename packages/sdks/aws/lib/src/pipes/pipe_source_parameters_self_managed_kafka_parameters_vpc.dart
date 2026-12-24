// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersSelfManagedKafkaParametersVpc({
  /// List of security groups associated with the stream. These security groups must all be in the same VPC. You can specify as many as five security groups. If you do not specify a security group, the default security group for the VPC is used.
  final pulumi.Input<List<String>?>? securityGroups,

  /// List of the subnets associated with the stream. These subnets must all be in the same VPC. You can specify as many as 16 subnets.
  final pulumi.Input<List<String>?>? subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroups': ?securityGroups,
      'subnets': ?subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
