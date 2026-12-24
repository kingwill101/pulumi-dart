// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceNetworkConfiguration({
  /// Whether tasks receive public IP addresses
  required final pulumi.Input<bool> assignPublicIp,

  /// Security groups associated with tasks
  required final pulumi.Input<List<String>> securityGroups,

  /// Subnets associated with tasks
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignPublicIp': assignPublicIp,
      'securityGroups': securityGroups,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignPublicIp: pulumi.decodeInput(
        map['assignPublicIp'],
        pulumi.decodeBool,
      ),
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
