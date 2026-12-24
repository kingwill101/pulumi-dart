// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScraperSourceVpc({
  /// List of security group IDs for the VPC configuration.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// List of subnet IDs. Must be in at least two different availability zones.
  required final pulumi.Input<List<String>> subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
