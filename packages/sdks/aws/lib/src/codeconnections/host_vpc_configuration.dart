// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HostVpcConfiguration({
  /// ID of the security group or security groups associated with the Amazon VPC connected to the infrastructure where your provider type is installed.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// The ID of the subnet or subnets associated with the Amazon VPC connected to the infrastructure where your provider type is installed.
  required final pulumi.Input<List<String>> subnetIds,

  /// Value of the TLS certificate associated with the infrastructure where your provider type is installed.
  final pulumi.Input<String?>? tlsCertificate,

  /// The ID of the Amazon VPC connected to the infrastructure where your provider type is installed.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'tlsCertificate': ?tlsCertificate,
      'vpcId': vpcId,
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
      tlsCertificate: pulumi.decodeOptionalInput(
        map['tlsCertificate'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
