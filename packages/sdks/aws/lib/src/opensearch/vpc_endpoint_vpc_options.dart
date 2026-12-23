// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class VpcEndpointVpcOptions {
  /// Availability Zones associated with the VPC endpoint.
  final pulumi.Input<List<String>?>? availabilityZones;
  /// List of security group IDs associated with the VPC endpoints for the domain. If you do not provide a security group ID, OpenSearch Service uses the default security group for the VPC.
  final pulumi.Input<List<String>?>? securityGroupIds;
  /// List of subnet IDs associated with the VPC endpoints for the domain. If your domain uses multiple Availability Zones, you need to provide two subnet IDs, one per zone. Otherwise, provide only one.
  final pulumi.Input<List<String>> subnetIds;
  /// ID of the VPC associated with the endpoint.
  final pulumi.Input<String?>? vpcId;

  /// Creates a new [VpcEndpointVpcOptions].
  /// [availabilityZones] Availability Zones associated with the VPC endpoint.
  /// [securityGroupIds] List of security group IDs associated with the VPC endpoints for the domain. If you do not provide a security group ID, OpenSearch Service uses the default security group for the VPC.
  /// [subnetIds] List of subnet IDs associated with the VPC endpoints for the domain. If your domain uses multiple Availability Zones, you need to provide two subnet IDs, one per zone. Otherwise, provide only one.
  /// [vpcId] ID of the VPC associated with the endpoint.
  const VpcEndpointVpcOptions({
    this.availabilityZones,
    this.securityGroupIds,
    required this.subnetIds,
    this.vpcId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': subnetIds,
      'vpcId': ?vpcId,
    };
  }

  factory VpcEndpointVpcOptions.fromMap(Map<String, dynamic> map) {
    return VpcEndpointVpcOptions(
      availabilityZones: (() { final guardedValue = map['availabilityZones']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      securityGroupIds: (() { final guardedValue = map['securityGroupIds']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      subnetIds: pulumi.Input.fromValue((map['subnetIds'] as List).cast<String>()),
      vpcId: (() { final guardedValue = map['vpcId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
