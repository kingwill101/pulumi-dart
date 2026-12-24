// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfigVpcConfig({
  /// VPC security group IDs.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// Subnet IDs.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': securityGroupIds,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
