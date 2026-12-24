// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcAttachment resources.
class const VpcAttachmentState({
  /// Whether Appliance Mode support is enabled. If enabled, a traffic flow between a source and destination uses the same Availability Zone for the VPC attachment for the lifetime of that flow. Valid values: `disable`, `enable`. Default value: `disable`.
  final pulumi.Input<String?>? applianceModeSupport,

  /// ARN of the attachment.
  final pulumi.Input<String?>? arn,

  /// Whether DNS support is enabled. Valid values: `disable`, `enable`. Default value: `enable`.
  final pulumi.Input<String?>? dnsSupport,

  /// Whether IPv6 support is enabled. Valid values: `disable`, `enable`. Default value: `disable`.
  final pulumi.Input<String?>? ipv6Support,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether Security Group Referencing Support is enabled. Valid values: `disable`, `enable`.
  final pulumi.Input<String?>? securityGroupReferencingSupport,

  /// Identifiers of EC2 Subnets.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value tags for the EC2 Transit Gateway VPC Attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Boolean whether the VPC Attachment should be associated with the EC2 Transit Gateway association default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`. **Setting this argument to** `false` will cause Terraform to remove the default association if it exists. This argument does not simply “ignore” the association; it actively manages (adds or removes) the association in AWS to match the value in your configuration. Do not attempt to manage the same association with both this resource and `aws.ec2transitgateway.RouteTableAssociation`, as this will cause perpetual diffs and resource churn. Use conditional logic to ensure only one resource manages the association at a time.
  final pulumi.Input<bool?>? transitGatewayDefaultRouteTableAssociation,

  /// Boolean whether the VPC Attachment should propagate routes with the EC2 Transit Gateway propagation default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`. **Setting this argument to** `false` will cause Terraform to remove the default propagation if it exists. This argument does not simply “ignore” the propagation; it actively manages (adds or removes) the propagation in AWS to match the value in your configuration. Do not attempt to manage the same propagation with both this resource and `aws.ec2transitgateway.RouteTablePropagation`, as this will cause perpetual diffs and resource churn. Use conditional logic to ensure only one resource manages the propagation at a time.
  final pulumi.Input<bool?>? transitGatewayDefaultRouteTablePropagation,

  /// Identifier of EC2 Transit Gateway.
  final pulumi.Input<String?>? transitGatewayId,

  /// Identifier of EC2 VPC.
  final pulumi.Input<String?>? vpcId,

  /// Identifier of the AWS account that owns the EC2 VPC.
  final pulumi.Input<String?>? vpcOwnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceModeSupport': ?applianceModeSupport,
      'arn': ?arn,
      'dnsSupport': ?dnsSupport,
      'ipv6Support': ?ipv6Support,
      'region': ?region,
      'securityGroupReferencingSupport': ?securityGroupReferencingSupport,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayDefaultRouteTableAssociation':
          ?transitGatewayDefaultRouteTableAssociation,
      'transitGatewayDefaultRouteTablePropagation':
          ?transitGatewayDefaultRouteTablePropagation,
      'transitGatewayId': ?transitGatewayId,
      'vpcId': ?vpcId,
      'vpcOwnerId': ?vpcOwnerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceModeSupport: pulumi.decodeOptionalInput(
        map['applianceModeSupport'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dnsSupport: pulumi.decodeOptionalInput(
        map['dnsSupport'],
        pulumi.decodeString,
      ),
      ipv6Support: pulumi.decodeOptionalInput(
        map['ipv6Support'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupReferencingSupport: pulumi.decodeOptionalInput(
        map['securityGroupReferencingSupport'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayDefaultRouteTableAssociation: pulumi.decodeOptionalInput(
        map['transitGatewayDefaultRouteTableAssociation'],
        pulumi.decodeBool,
      ),
      transitGatewayDefaultRouteTablePropagation: pulumi.decodeOptionalInput(
        map['transitGatewayDefaultRouteTablePropagation'],
        pulumi.decodeBool,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcOwnerId: pulumi.decodeOptionalInput(
        map['vpcOwnerId'],
        pulumi.decodeString,
      ),
    );
  }
}
