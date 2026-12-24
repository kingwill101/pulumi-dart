// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VPCDerivedInfo
class const VPCDerivedInfoResponse({
  /// &lt;p&gt;The list of Availability Zones associated with the VPC subnets.&lt;/p&gt;
  final pulumi.Input<List<String>?>? availabilityZones,

  /// &lt;p&gt;The list of security group IDs associated with the VPC endpoints for the domain.&lt;/p&gt;
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// &lt;p&gt;A list of subnet IDs associated with the VPC endpoints for the domain.&lt;/p&gt;
  final pulumi.Input<List<String>?>? subnetIds,

  /// &lt;p&gt;The ID for your VPC. Amazon VPC generates this value when you create a VPC.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
