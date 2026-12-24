// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreCodeInterpreterNetworkConfigurationVpcConfig({
  /// Security groups associated with the VPC configuration.
  required final pulumi.Input<List<String>> securityGroups,

  /// Subnets associated with the VPC configuration.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroups': securityGroups,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroups: pulumi.decodeInput(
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
