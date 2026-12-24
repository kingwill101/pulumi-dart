// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_connect_connect_args_doc}
/// The set of arguments for Connect.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_connect_connect_args_doc}
class const ConnectArgs({
  /// The tunnel protocol. Valid values: `gre`. Default is `gre`.
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Connect. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Boolean whether the Connect should be associated with the EC2 Transit Gateway association default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`.
  final pulumi.Input<bool?>? transitGatewayDefaultRouteTableAssociation,

  /// Boolean whether the Connect should propagate routes with the EC2 Transit Gateway propagation default route table. This cannot be configured or perform drift detection with Resource Access Manager shared EC2 Transit Gateways. Default value: `true`.
  final pulumi.Input<bool?>? transitGatewayDefaultRouteTablePropagation,

  /// Identifier of EC2 Transit Gateway.
  required final pulumi.Input<String> transitGatewayId,

  /// The underlying VPC attachment
  required final pulumi.Input<String> transportAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocol': ?protocol,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayDefaultRouteTableAssociation':
          ?transitGatewayDefaultRouteTableAssociation,
      'transitGatewayDefaultRouteTablePropagation':
          ?transitGatewayDefaultRouteTablePropagation,
      'transitGatewayId': transitGatewayId,
      'transportAttachmentId': transportAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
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
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      transportAttachmentId: pulumi.decodeInput(
        map['transportAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
