// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcAttachmentAccepter resources.
class const VpcAttachmentAccepterState({
  /// Whether Appliance Mode support is enabled. Valid values: `disable`, `enable`.
  final pulumi.Input<String?>? applianceModeSupport,

  /// Whether DNS support is enabled. Valid values: `disable`, `enable`.
  final pulumi.Input<String?>? dnsSupport,

  /// Whether IPv6 support is enabled. Valid values: `disable`, `enable`.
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

  /// The ID of the EC2 Transit Gateway Attachment to manage.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// Boolean whether the VPC Attachment should be associated with the EC2 Transit Gateway association default route table. Default value: `true`.
  final pulumi.Input<bool?>? transitGatewayDefaultRouteTableAssociation,

  /// Boolean whether the VPC Attachment should propagate routes with the EC2 Transit Gateway propagation default route table. Default value: `true`.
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
      'dnsSupport': ?dnsSupport,
      'ipv6Support': ?ipv6Support,
      'region': ?region,
      'securityGroupReferencingSupport': ?securityGroupReferencingSupport,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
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
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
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
