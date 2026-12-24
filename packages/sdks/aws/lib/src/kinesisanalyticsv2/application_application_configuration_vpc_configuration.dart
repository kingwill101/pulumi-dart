// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationVpcConfiguration({
  /// Security Group IDs used by the VPC configuration.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// Subnet IDs used by the VPC configuration.
  required final pulumi.Input<List<String>> subnetIds,

  /// Identifier of the VPC configuration.
  final pulumi.Input<String?>? vpcConfigurationId,

  /// Identifier of the VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'vpcConfigurationId': ?vpcConfigurationId,
      'vpcId': ?vpcId,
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
      vpcConfigurationId: pulumi.decodeOptionalInput(
        map['vpcConfigurationId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
